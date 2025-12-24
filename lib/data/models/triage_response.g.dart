// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'triage_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TriageResponse _$TriageResponseFromJson(Map<String, dynamic> json) =>
    TriageResponse(
      transcript: json['transcript'] as String,
      riskLevel: json['risk_level'] as String,
      suspectedDiagnosis: json['suspected_diagnosis'] as String,
      question: json['question'] as String,
      triageQuestion: json['triage_question'] as String,
      differentialDiagnosis: (json['differential_diagnosis'] as List<dynamic>)
          .map((e) => DifferentialDiagnosis.fromJson(e as Map<String, dynamic>))
          .toList(),
      recommendation: json['recommendation'] as String,
    );

Map<String, dynamic> _$TriageResponseToJson(TriageResponse instance) =>
    <String, dynamic>{
      'transcript': instance.transcript,
      'risk_level': instance.riskLevel,
      'suspected_diagnosis': instance.suspectedDiagnosis,
      'question': instance.question,
      'triage_question': instance.triageQuestion,
      'differential_diagnosis': instance.differentialDiagnosis,
      'recommendation': instance.recommendation,
    };

DifferentialDiagnosis _$DifferentialDiagnosisFromJson(
        Map<String, dynamic> json) =>
    DifferentialDiagnosis(
      name: json['name'] as String,
      likelihood: json['likelihood'] as String,
      whyConsidered: json['why_considered'] as String,
      ruleOut: json['rule_out'] as String,
    );

Map<String, dynamic> _$DifferentialDiagnosisToJson(
        DifferentialDiagnosis instance) =>
    <String, dynamic>{
      'name': instance.name,
      'likelihood': instance.likelihood,
      'why_considered': instance.whyConsidered,
      'rule_out': instance.ruleOut,
    };
