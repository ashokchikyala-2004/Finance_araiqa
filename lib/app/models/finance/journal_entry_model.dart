class JournalEntryModel {
  const JournalEntryModel({
    required this.id,
    required this.voucherNo,
    required this.transactionDate,
    required this.description,
    required this.branchName,
    required this.referenceNo,
    required this.entryType,
    required this.status,
    required this.amount,
    this.branchId = '',
    this.orgId = '',
    this.businessUnitId = '',
    this.fiscalYearId = '',
    this.createdBy = '',
    this.voucherTypeId,
  });

  final String id;
  final String voucherNo;
  final String transactionDate;
  final String description;
  final String branchName;
  final String referenceNo;
  final String entryType;
  final String status;
  final String amount;
  final String branchId;
  final String orgId;
  final String businessUnitId;
  final String fiscalYearId;
  final String createdBy;
  final int? voucherTypeId;

  factory JournalEntryModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryModel(
      id: json['id']?.toString() ?? '',
      voucherNo: json['voucher_no']?.toString() ?? '',
      transactionDate: json['transaction_date']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      branchName: json['branch_name']?.toString() ?? '',
      referenceNo: json['reference_no']?.toString() ?? '',
      entryType: json['entry_type']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      amount: json['amount']?.toString() ?? '0',
      branchId: json['branch_id']?.toString() ?? '',
      orgId: json['org_id']?.toString() ?? '',
      businessUnitId: json['business_unit_id']?.toString() ?? '',
      fiscalYearId: json['fiscal_year_id']?.toString() ?? '',
      createdBy: json['created_by']?.toString() ?? '',
      voucherTypeId: json['voucher_type_id'] is int
          ? json['voucher_type_id'] as int
          : int.tryParse(json['voucher_type_id']?.toString() ?? ''),
    );
  }

  JournalEntryModel copyWith({
    String? description,
    String? referenceNo,
    String? status,
    String? amount,
  }) {
    return JournalEntryModel(
      id: id,
      voucherNo: voucherNo,
      transactionDate: transactionDate,
      description: description ?? this.description,
      branchName: branchName,
      referenceNo: referenceNo ?? this.referenceNo,
      entryType: entryType,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      branchId: branchId,
      orgId: orgId,
      businessUnitId: businessUnitId,
      fiscalYearId: fiscalYearId,
      createdBy: createdBy,
      voucherTypeId: voucherTypeId,
    );
  }
}
