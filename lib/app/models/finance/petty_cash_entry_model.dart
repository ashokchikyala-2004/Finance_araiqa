class PettyCashEntryModel {
  const PettyCashEntryModel({
    required this.id,
    required this.voucherNo,
    required this.transactionDate,
    required this.referenceNo,
    required this.description,
    required this.status,
    required this.entryType,
    required this.totalAmount,
  });

  final String id;
  final String voucherNo;
  final String transactionDate;
  final String referenceNo;
  final String description;
  final String status;
  final String entryType;
  final num totalAmount;

  factory PettyCashEntryModel.fromJson(Map<String, dynamic> json) {
    final amount = json['totalAmount'];
    return PettyCashEntryModel(
      id: json['id']?.toString() ?? '',
      voucherNo: json['voucherNo']?.toString() ?? '',
      transactionDate: json['transactionDate']?.toString() ?? '',
      referenceNo: json['referenceNo']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      entryType: json['entryType']?.toString() ?? '',
      totalAmount:
          amount is num ? amount : num.tryParse(amount?.toString() ?? '') ?? 0,
    );
  }
}
