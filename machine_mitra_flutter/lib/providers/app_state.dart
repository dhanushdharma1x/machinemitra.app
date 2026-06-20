import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  String? user; // Phone number
  String userName = '';
  String businessName = '';
  String address = '';
  String theme = 'dark';
  
  List<Machine> machines = [];
  List<WorkEntry> workEntries = [];
  List<Payment> payments = [];
  List<Expense> expenses = [];

  bool isLoading = true;

  Future<void> loadState() async {
    final prefs = await SharedPreferences.getInstance();
    
    user = prefs.getString('user');
    userName = prefs.getString('userName') ?? '';
    businessName = prefs.getString('businessName') ?? '';
    address = prefs.getString('address') ?? '';
    theme = prefs.getString('theme') ?? 'dark';
    
    final machinesJson = prefs.getString('machines');
    if (machinesJson != null) {
      Iterable l = json.decode(machinesJson);
      machines = List<Machine>.from(l.map((model) => Machine.fromJson(model)));
    }
    
    final workEntriesJson = prefs.getString('workEntries');
    if (workEntriesJson != null) {
      Iterable l = json.decode(workEntriesJson);
      workEntries = List<WorkEntry>.from(l.map((model) => WorkEntry.fromJson(model)));
    }
    
    final paymentsJson = prefs.getString('payments');
    if (paymentsJson != null) {
      Iterable l = json.decode(paymentsJson);
      payments = List<Payment>.from(l.map((model) => Payment.fromJson(model)));
    }
    
    final expensesJson = prefs.getString('expenses');
    if (expensesJson != null) {
      Iterable l = json.decode(expensesJson);
      expenses = List<Expense>.from(l.map((model) => Expense.fromJson(model)));
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> saveState() async {
    final prefs = await SharedPreferences.getInstance();
    
    if (user != null) prefs.setString('user', user!);
    prefs.setString('userName', userName);
    prefs.setString('businessName', businessName);
    prefs.setString('address', address);
    prefs.setString('theme', theme);
    
    prefs.setString('machines', json.encode(machines));
    prefs.setString('workEntries', json.encode(workEntries));
    prefs.setString('payments', json.encode(payments));
    prefs.setString('expenses', json.encode(expenses));
    
    notifyListeners();
  }

  // --- Auth Actions ---
  void login(String phone) {
    user = phone;
    saveState();
  }
  
  void completeOnboarding(String name, String bName) {
    userName = name;
    businessName = bName;
    saveState();
  }
  
  void logout() {
    user = null;
    userName = '';
    businessName = '';
    address = '';
    machines.clear();
    workEntries.clear();
    payments.clear();
    expenses.clear();
    saveState();
  }
  
  // --- Profile Actions ---
  void updateProfile(String name, String bName, String addr, String thm) {
    userName = name;
    businessName = bName;
    address = addr;
    theme = thm;
    saveState();
  }

  // --- Machine Actions ---
  void addMachine(Machine m) {
    machines.add(m);
    saveState();
  }
  
  void updateMachine(Machine m) {
    int index = machines.indexWhere((element) => element.id == m.id);
    if (index != -1) {
      machines[index] = m;
      saveState();
    }
  }

  void deleteMachine(String id) {
    machines.removeWhere((m) => m.id == id);
    saveState();
  }

  // --- Work Actions ---
  void addWorkEntry(WorkEntry w) {
    workEntries.insert(0, w);
    saveState();
  }

  // --- Payment Actions ---
  void addPayment(Payment p) {
    payments.insert(0, p);
    saveState();
  }
  
  void updatePayment(Payment p) {
    int index = payments.indexWhere((element) => element.id == p.id);
    if (index != -1) {
      payments[index] = p;
      saveState();
    }
  }

  // --- Expense Actions ---
  void addExpense(Expense e) {
    expenses.insert(0, e);
    saveState();
  }
}
