// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TransactionAdapter extends TypeAdapter<Transaction> {
  @override
  final typeId = 4;

  @override
  Transaction read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0,
        field1,
        field2,
        field3,
        field4,
        field5,
        field6,
        field7,
        field8,
        field9,
        field10,
        field11,
        field12,
        field13,
        field14,
        field15;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        case 5:
          field5 = reader.read();
        case 6:
          field6 = reader.read();
        case 7:
          field7 = reader.read();
        case 8:
          field8 = reader.read();
        case 9:
          field9 = reader.read();
        case 10:
          field10 = reader.read();
        case 11:
          field11 = reader.read();
        case 12:
          field12 = reader.read();
        case 13:
          field13 = reader.read();
        case 14:
          field14 = reader.read();
        case 15:
          field15 = reader.read();
        default:
          reader.read();
      }
    }
    return Transaction(
      id: field0 as String,
      groupId: field1 as String,
      type: field2 as TransactionType,
      description: field3 as String,
      totalAmount: (field4 as num).toDouble(),
      payers: (field5 as Map).cast<String, double>(),
      splits: (field6 as Map).cast<String, double>(),
      splitMode: field7 as SplitMode,
      timestamp: field8 as DateTime,
      notes: field9 as String?,
      createdBy: field10 as String,
      category: field11 == null
          ? ExpenseCategory.general
          : field11 as ExpenseCategory,
      receiptPath: field12 as String?,
      isRecurring: field13 == null ? false : field13 as bool,
      recurringFrequency: field14 as String?,
      currency: field15 as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Transaction obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.groupId)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.totalAmount)
      ..writeByte(5)
      ..write(obj.payers)
      ..writeByte(6)
      ..write(obj.splits)
      ..writeByte(7)
      ..write(obj.splitMode)
      ..writeByte(8)
      ..write(obj.timestamp)
      ..writeByte(9)
      ..write(obj.notes)
      ..writeByte(10)
      ..write(obj.createdBy)
      ..writeByte(11)
      ..write(obj.category)
      ..writeByte(12)
      ..write(obj.receiptPath)
      ..writeByte(13)
      ..write(obj.isRecurring)
      ..writeByte(14)
      ..write(obj.recurringFrequency)
      ..writeByte(15)
      ..write(obj.currency);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Transaction _$TransactionFromJson(Map<String, dynamic> json) => Transaction(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      description: json['description'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      payers: (json['payers'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      splits: (json['splits'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      splitMode: $enumDecode(_$SplitModeEnumMap, json['splitMode']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      notes: json['notes'] as String?,
      createdBy: json['createdBy'] as String,
      category:
          $enumDecodeNullable(_$ExpenseCategoryEnumMap, json['category']) ??
              ExpenseCategory.general,
      receiptPath: json['receiptPath'] as String?,
      isRecurring: json['isRecurring'] as bool? ?? false,
      recurringFrequency: json['recurringFrequency'] as String?,
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$TransactionToJson(Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'description': instance.description,
      'totalAmount': instance.totalAmount,
      'payers': instance.payers,
      'splits': instance.splits,
      'splitMode': _$SplitModeEnumMap[instance.splitMode]!,
      'timestamp': instance.timestamp.toIso8601String(),
      'notes': instance.notes,
      'createdBy': instance.createdBy,
      'category': _$ExpenseCategoryEnumMap[instance.category]!,
      'receiptPath': instance.receiptPath,
      'isRecurring': instance.isRecurring,
      'recurringFrequency': instance.recurringFrequency,
      'currency': instance.currency,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.expense: 'expense',
  TransactionType.payment: 'payment',
};

const _$SplitModeEnumMap = {
  SplitMode.equal: 'equal',
  SplitMode.unequal: 'unequal',
  SplitMode.percent: 'percent',
  SplitMode.shares: 'shares',
};

const _$ExpenseCategoryEnumMap = {
  ExpenseCategory.general: 'general',
  ExpenseCategory.food: 'food',
  ExpenseCategory.entertainment: 'entertainment',
  ExpenseCategory.transport: 'transport',
  ExpenseCategory.utilities: 'utilities',
  ExpenseCategory.shopping: 'shopping',
  ExpenseCategory.groceries: 'groceries',
  ExpenseCategory.rent: 'rent',
  ExpenseCategory.healthcare: 'healthcare',
  ExpenseCategory.travel: 'travel',
  ExpenseCategory.other: 'other',
};
