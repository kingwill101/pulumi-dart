// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_inspect_template_inspect_config_min_likelihood_per_info_type_info_type.dart';

class const PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoType({
  /// Type of information the likeliness threshold applies to. Only one likelihood per infoType should be provided.
  /// If InfoTypeLikelihood does not have an info_type, the configuration fails.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoTypeInfoType?
  >?
  infoType,

  /// Only returns findings equal or above this threshold. See https://cloud.google.com/dlp/docs/likelihood for more info.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  required final pulumi.Input<String> minLikelihood,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoType':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoTypeInfoType,
            Map<String, dynamic>
          >(infoType, (value) => value.toMap()),
      'minLikelihood': minLikelihood,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoType: pulumi.decodeOptionalObjectInput(
        map['infoType'],
        PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoTypeInfoType
            .fromMap,
      ),
      minLikelihood: pulumi.decodeInput(
        map['minLikelihood'],
        pulumi.decodeString,
      ),
    );
  }
}
