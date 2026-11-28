import 'package:flutter/foundation.dart';
import 'package:quiver/core.dart';

import 'index.dart';

@immutable
class MedicalHistory {

  const MedicalHistory({
    this.id,
    this.code,
    this.creationDate,
    this.details,
    this.observation,
    this.patient,
    this.status,
  });

  final String? id;
  final String? code;
  final DateTime? creationDate;
  final List<MedicalHistoryDetail>? details;
  final String? observation;
  final Patient? patient;
  final bool? status;

  factory MedicalHistory.fromJson(Map<String,dynamic> json) => MedicalHistory(
    id: json['_id']?.toString(),
    code: json['code']?.toString(),
    creationDate: json['creationDate'] != null ? DateTime.parse(json['creationDate'] as String) : null,
    details: json['details'] != null ? (json['details'] as List? ?? []).map((e) => MedicalHistoryDetail.fromJson(e as Map<String, dynamic>)).toList() : null,
    observation: json['observation']?.toString(),
    patient: json['patient'] != null ? Patient.fromJson(json['patient'] as Map<String, dynamic>) : null,
    status: json['status'] != null ? json['status'] as bool : null
  );
  
  Map<String, dynamic> toJson() => {
    '_id': id,
    'code': code,
    'creationDate': creationDate?.toIso8601String(),
    'details': details?.map((e) => e.toJson()).toList(),
    'observation': observation,
    'patient': patient?.toJson(),
    'status': status
  };

  MedicalHistory clone() => MedicalHistory(
    id: id,
    code: code,
    creationDate: creationDate,
    details: details?.map((e) => e.clone()).toList(),
    observation: observation,
    patient: patient?.clone(),
    status: status
  );


  MedicalHistory copyWith({
    Optional<String?>? id,
    Optional<String?>? code,
    Optional<DateTime?>? creationDate,
    Optional<List<MedicalHistoryDetail>?>? details,
    Optional<String?>? observation,
    Optional<Patient?>? patient,
    Optional<bool?>? status
  }) => MedicalHistory(
    id: checkOptional(id, () => this.id),
    code: checkOptional(code, () => this.code),
    creationDate: checkOptional(creationDate, () => this.creationDate),
    details: checkOptional(details, () => this.details),
    observation: checkOptional(observation, () => this.observation),
    patient: checkOptional(patient, () => this.patient),
    status: checkOptional(status, () => this.status),
  );

  @override
  bool operator ==(Object other) => identical(this, other)
    || other is MedicalHistory && id == other.id && code == other.code && creationDate == other.creationDate && details == other.details && observation == other.observation && patient == other.patient && status == other.status;

  @override
  int get hashCode => id.hashCode ^ code.hashCode ^ creationDate.hashCode ^ details.hashCode ^ observation.hashCode ^ patient.hashCode ^ status.hashCode;
}
