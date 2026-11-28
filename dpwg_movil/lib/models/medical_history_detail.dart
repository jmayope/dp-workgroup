import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';

import 'index.dart';

@immutable
class MedicalHistoryDetail {

  const MedicalHistoryDetail({
    this.diagnosticNumber,
    this.type,
    this.activity,
    this.medicalStaff,
    this.attentionDate,
    this.createAt,
  });

  final int? diagnosticNumber;
  final String? type;
  final String? activity;
  final String? medicalStaff;
  final String? attentionDate;
  final DateTime? createAt;

  factory MedicalHistoryDetail.fromJson(Map<String,dynamic> json) => MedicalHistoryDetail(
    diagnosticNumber: json['diagnosticNumber'] != null ? json['diagnosticNumber'] as int : null,
    type: json['type']?.toString(),
    activity: json['activity']?.toString(),
    medicalStaff: json['medicalStaff']?.toString(),
    attentionDate: json['attentionDate']?.toString(),
    createAt: json['createAt'] != null ? DateTime.parse(json['createAt'] as String) : null
  );
  
  Map<String, dynamic> toJson() => {
    'diagnosticNumber': diagnosticNumber,
    'type': type,
    'activity': activity,
    'medicalStaff': medicalStaff,
    'attentionDate': attentionDate,
    'createAt': createAt?.toIso8601String()
  };

  MedicalHistoryDetail clone() => MedicalHistoryDetail(
    diagnosticNumber: diagnosticNumber,
    type: type,
    activity: activity,
    medicalStaff: medicalStaff,
    attentionDate: attentionDate,
    createAt: createAt
  );


  MedicalHistoryDetail copyWith({
    Optional<int?>? diagnosticNumber,
    Optional<String?>? type,
    Optional<String?>? activity,
    Optional<String?>? medicalStaff,
    Optional<String?>? attentionDate,
    Optional<DateTime?>? createAt
  }) => MedicalHistoryDetail(
    diagnosticNumber: checkOptional(diagnosticNumber, () => this.diagnosticNumber),
    type: checkOptional(type, () => this.type),
    activity: checkOptional(activity, () => this.activity),
    medicalStaff: checkOptional(medicalStaff, () => this.medicalStaff),
    attentionDate: checkOptional(attentionDate, () => this.attentionDate),
    createAt: checkOptional(createAt, () => this.createAt),
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is MedicalHistoryDetail && diagnosticNumber == other.diagnosticNumber && type == other.type && activity == other.activity && medicalStaff == other.medicalStaff && attentionDate == other.attentionDate && createAt == other.createAt;

  @override
  int get hashCode => diagnosticNumber.hashCode ^ type.hashCode ^ activity.hashCode ^ medicalStaff.hashCode ^ attentionDate.hashCode ^ createAt.hashCode;
}
