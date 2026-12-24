import 'package:pulumi/pulumi.dart' as pulumi;

import 'bandit_policy_response.dart';
import 'median_stopping_policy_response.dart';
import 'truncation_selection_policy_response.dart';

/// Model sweeping and hyperparameter sweeping related settings.
class const ImageSweepSettingsResponse({
  /// Type of early termination policy.
  final pulumi.Input<dynamic>? earlyTermination,

  /// [Required] Type of the hyperparameter sampling algorithms.
  required final pulumi.Input<String> samplingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earlyTermination': ?earlyTermination,
      'samplingAlgorithm': samplingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earlyTermination: pulumi.decodeOptionalInput(
        map['earlyTermination'],
        (value) => value,
      ),
      samplingAlgorithm: pulumi.decodeInput(
        map['samplingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'policyType' wire property.
sealed class ImageSweepSettingsResponseEarlyTerminationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(Map<String, dynamic> map) => switch (map['policyType']) {
    'Bandit' =>
      ImageSweepSettingsResponseEarlyTerminationUnionAsBanditPolicyResponse(
        BanditPolicyResponse.fromMap(map),
      ),
    'MedianStopping' =>
      ImageSweepSettingsResponseEarlyTerminationUnionAsMedianStoppingPolicyResponse(
        MedianStoppingPolicyResponse.fromMap(map),
      ),
    'TruncationSelection' =>
      ImageSweepSettingsResponseEarlyTerminationUnionAsTruncationSelectionPolicyResponse(
        TruncationSelectionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ImageSweepSettingsResponseEarlyTerminationUnion discriminator',
    ),
  };
}

final class const ImageSweepSettingsResponseEarlyTerminationUnionAsBanditPolicyResponse(
  final BanditPolicyResponse value,
) extends ImageSweepSettingsResponseEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {'policyType': 'Bandit', ...value.toMap()};
}

final class const ImageSweepSettingsResponseEarlyTerminationUnionAsMedianStoppingPolicyResponse(
  final MedianStoppingPolicyResponse value,
) extends ImageSweepSettingsResponseEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'MedianStopping',
    ...value.toMap(),
  };
}

final class const ImageSweepSettingsResponseEarlyTerminationUnionAsTruncationSelectionPolicyResponse(
  final TruncationSelectionPolicyResponse value,
) extends ImageSweepSettingsResponseEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'TruncationSelection',
    ...value.toMap(),
  };
}
