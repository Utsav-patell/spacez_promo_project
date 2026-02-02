// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PromoCodeModel {
  final String id;
  final String code;
  final String description;
  final String cuponCategory;
  final double discountAmount;
  final bool isActive;
  final DateTime expiryDate;
  final double minBookingAmount;

  PromoCodeModel({
    required this.id,
    required this.code,
    required this.description,
    this.cuponCategory = 'General',
    required this.discountAmount,
    this.isActive = true,
    required this.expiryDate,
    this.minBookingAmount = 0.0,
  });

  PromoCodeModel copyWith({
    String? id,
    String? code,
    String? description,
    String? cuponCategory,
    double? discountAmount,
    bool? isActive,
    DateTime? expiryDate,
    double? minBookingAmount,
  }) {
    return PromoCodeModel(
      id: id ?? this.id,
      code: code ?? this.code,
      description: description ?? this.description,
      cuponCategory: cuponCategory ?? this.cuponCategory,
      discountAmount: discountAmount ?? this.discountAmount,
      isActive: isActive ?? this.isActive,
      expiryDate: expiryDate ?? this.expiryDate,
      minBookingAmount: minBookingAmount ?? this.minBookingAmount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'code': code,
      'description': description,
      'cuponCategory': cuponCategory,
      'discountAmount': discountAmount,
      'isActive': isActive,
      'expiryDate': expiryDate.millisecondsSinceEpoch,
      'minBookingAmount': minBookingAmount,
    };
  }

  factory PromoCodeModel.fromMap(Map<String, dynamic> map) {
    return PromoCodeModel(
      id: map['id'] as String,
      code: map['code'] as String,
      description: map['description'] as String,
      cuponCategory: map['cuponCategory'] as String,
      discountAmount: map['discountAmount'] as double,
      isActive: map['isActive'] as bool,
      expiryDate: DateTime.fromMillisecondsSinceEpoch(map['expiryDate'] as int),
      minBookingAmount: map['minBookingAmount'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory PromoCodeModel.fromJson(String source) =>
      PromoCodeModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PromoCodeModel(id: $id, code: $code, description: $description, cuponCategory: $cuponCategory, discountAmount: $discountAmount, isActive: $isActive, expiryDate: $expiryDate, minBookingAmount: $minBookingAmount)';
  }

  @override
  bool operator ==(covariant PromoCodeModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.code == code &&
        other.description == description &&
        other.cuponCategory == cuponCategory &&
        other.discountAmount == discountAmount &&
        other.isActive == isActive &&
        other.expiryDate == expiryDate &&
        other.minBookingAmount == minBookingAmount;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        code.hashCode ^
        description.hashCode ^
        cuponCategory.hashCode ^
        discountAmount.hashCode ^
        isActive.hashCode ^
        expiryDate.hashCode ^
        minBookingAmount.hashCode;
  }
}
