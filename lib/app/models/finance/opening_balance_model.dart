class OpeningBalanceModel {
  const OpeningBalanceModel({
    required this.id,
    required this.voucherNumber,
    required this.transactionNumber,
    required this.voucherDate,
    required this.totalDebit,
    required this.totalCredit,
    required this.isPosted,
    required this.isBalanced,
    required this.remarks,
  });

  final String id;
  final String voucherNumber;
  final String transactionNumber;
  final String voucherDate;
  final String totalDebit;
  final String totalCredit;
  final bool isPosted;
  final bool isBalanced;
  final String remarks;

  factory OpeningBalanceModel.fromJson(Map<String, dynamic> json) {
    return OpeningBalanceModel(
      id: json['id']?.toString() ?? '',
      voucherNumber: json['voucher_number']?.toString() ?? '',
      transactionNumber: json['transaction_number']?.toString() ?? '',
      voucherDate: json['voucher_date']?.toString() ?? '',
      totalDebit: json['total_debit']?.toString() ?? '0',
      totalCredit: json['total_credit']?.toString() ?? '0',
      isPosted: json['is_posted'] == true,
      isBalanced: json['is_balanced'] == true,
      remarks: json['remarks']?.toString() ?? '',
    );
  }
}
