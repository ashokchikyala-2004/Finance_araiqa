class GeneralLedgerEntryModel {
  const GeneralLedgerEntryModel({
    required this.id,
    required this.voucherNo,
    required this.transactionNo,
    required this.date,
    required this.accountCode,
    required this.accountName,
    required this.description,
    required this.debit,
    required this.credit,
    required this.balance,
  });

  final String id;
  final String voucherNo;
  final String transactionNo;
  final String date;
  final String accountCode;
  final String accountName;
  final String description;
  final num debit;
  final num credit;
  final num balance;

  factory GeneralLedgerEntryModel.fromJson(Map<String, dynamic> json) {
    num parseNumber(dynamic value) {
      if (value is num) return value;
      return num.tryParse(value?.toString() ?? '') ?? 0;
    }

    return GeneralLedgerEntryModel(
      id: json['id']?.toString() ?? '',
      voucherNo: json['voucher_no']?.toString() ?? '',
      transactionNo: json['transaction_no']?.toString() ??
          json['voucher_no']?.toString() ??
          '',
      date: json['date']?.toString() ?? '',
      accountCode: json['account_code']?.toString() ?? '',
      accountName: json['account_name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      debit: parseNumber(json['debit']),
      credit: parseNumber(json['credit']),
      balance: parseNumber(json['balance']),
    );
  }
}
