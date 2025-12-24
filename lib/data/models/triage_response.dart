import 'package:json_annotation/json_annotation.dart';

part 'triage_response.g.dart';

@JsonSerializable()
class TriageResponse {
  final String transcript;
  @JsonKey(name: 'risk_level')
  final String riskLevel;
  @JsonKey(name: 'suspected_diagnosis')
  final String suspectedDiagnosis;
  final String question;
  @JsonKey(name: 'triage_question')
  final String triageQuestion;
  @JsonKey(name: 'differential_diagnosis')
  final List<DifferentialDiagnosis> differentialDiagnosis;
  final String recommendation;

  TriageResponse({
    required this.transcript,
    required this.riskLevel,
    required this.suspectedDiagnosis,
    required this.question,
    required this.triageQuestion,
    required this.differentialDiagnosis,
    required this.recommendation,
  });

  factory TriageResponse.fromJson(Map<String, dynamic> json) =>
      _$TriageResponseFromJson(json);
  Map<String, dynamic> toJson() => _$TriageResponseToJson(this);
}

@JsonSerializable()
class DifferentialDiagnosis {
  final String name;
  final String likelihood;
  @JsonKey(name: 'why_considered')
  final String whyConsidered;
  @JsonKey(name: 'rule_out')
  final String ruleOut;

  DifferentialDiagnosis({
    required this.name,
    required this.likelihood,
    required this.whyConsidered,
    required this.ruleOut,
  });

  factory DifferentialDiagnosis.fromJson(Map<String, dynamic> json) =>
      _$DifferentialDiagnosisFromJson(json);
  Map<String, dynamic> toJson() => _$DifferentialDiagnosisToJson(this);
}
