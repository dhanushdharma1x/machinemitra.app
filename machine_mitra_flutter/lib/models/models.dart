class Machine {
  final String id;
  String type;
  String name;
  String? hitachiModel;
  String regNo;
  double hourlyRate;
  String status;

  Machine({
    required this.id,
    required this.type,
    required this.name,
    this.hitachiModel,
    required this.regNo,
    required this.hourlyRate,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'name': name,
    'hitachiModel': hitachiModel,
    'regNo': regNo,
    'hourlyRate': hourlyRate,
    'status': status,
  };

  factory Machine.fromJson(Map<String, dynamic> json) => Machine(
    id: json['id'],
    type: json['type'] ?? 'Other',
    name: json['name'],
    hitachiModel: json['hitachiModel'],
    regNo: json['regNo'],
    hourlyRate: (json['hourlyRate'] ?? 0).toDouble(),
    status: json['status'],
  );
}

class WorkEntry {
  final String id;
  String machineId;
  String customerName;
  String location;
  String billingType;
  double hours;
  double rate;
  double total;
  String date;
  String paymentStatus;

  WorkEntry({
    required this.id,
    required this.machineId,
    required this.customerName,
    required this.location,
    required this.billingType,
    required this.hours,
    required this.rate,
    required this.total,
    required this.date,
    required this.paymentStatus,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'machineId': machineId,
    'customerName': customerName,
    'location': location,
    'billingType': billingType,
    'hours': hours,
    'rate': rate,
    'total': total,
    'date': date,
    'paymentStatus': paymentStatus,
  };

  factory WorkEntry.fromJson(Map<String, dynamic> json) => WorkEntry(
    id: json['id'],
    machineId: json['machineId'],
    customerName: json['customerName'],
    location: json['location'],
    billingType: json['billingType'],
    hours: (json['hours'] ?? 0).toDouble(),
    rate: (json['rate'] ?? 0).toDouble(),
    total: (json['total'] ?? 0).toDouble(),
    date: json['date'],
    paymentStatus: json['paymentStatus'],
  );
}

class Payment {
  final String id;
  String? workEntryId;
  String customer;
  double amountReceived;
  double totalBill;
  double pendingAmount;
  String status;
  String date;

  Payment({
    required this.id,
    this.workEntryId,
    required this.customer,
    required this.amountReceived,
    required this.totalBill,
    required this.pendingAmount,
    required this.status,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'workEntryId': workEntryId,
    'customer': customer,
    'amountReceived': amountReceived,
    'totalBill': totalBill,
    'pendingAmount': pendingAmount,
    'status': status,
    'date': date,
  };

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
    id: json['id'],
    workEntryId: json['workEntryId'],
    customer: json['customer'],
    amountReceived: (json['amountReceived'] ?? json['amount'] ?? 0).toDouble(),
    totalBill: (json['totalBill'] ?? json['amount'] ?? 0).toDouble(),
    pendingAmount: (json['pendingAmount'] ?? 0).toDouble(),
    status: json['status'],
    date: json['date'],
  );
}

class Expense {
  final String id;
  String category;
  String? machineId;
  double amount;
  String note;
  double? liters;
  String date;

  Expense({
    required this.id,
    required this.category,
    this.machineId,
    required this.amount,
    required this.note,
    this.liters,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'category': category,
    'machineId': machineId,
    'amount': amount,
    'note': note,
    'liters': liters,
    'date': date,
  };

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    id: json['id'],
    category: json['category'],
    machineId: json['machineId'],
    amount: (json['amount'] ?? 0).toDouble(),
    note: json['note'],
    liters: json['liters'] != null ? (json['liters']).toDouble() : null,
    date: json['date'],
  );
}
