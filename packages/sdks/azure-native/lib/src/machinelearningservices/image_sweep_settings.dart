import 'package:pulumi/pulumi.dart' as pulumi;

import 'bandit_policy.dart';
import 'median_stopping_policy.dart';
import 'truncation_selection_policy.dart';

/// Model sweeping and hyperparameter sweeping related settings.
class const ImageSweepSettings({
  /// Type of early termination policy.
  final pulumi.Input<dynamic>? earlyTermination,

  /// [Required] Type of the hyperparameter sampling algorithms.
  required final pulumi.Input<dynamic> samplingAlgorithm,
}) {
  /// Typed view of [earlyTermination].
  pulumi.Output<ImageSweepSettingsEarlyTerminationUnion?>?
  get earlyTerminationValue => switch (earlyTermination) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ImageSweepSettingsEarlyTerminationUnion?>(
        input,
        (value) => value == null
            ? null
            : ImageSweepSettingsEarlyTerminationUnion.fromValue(value),
      ),
  };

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
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'policyType' wire property.
sealed class ImageSweepSettingsEarlyTerminationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ImageSweepSettingsEarlyTerminationUnion item => item,
    BanditPolicy item => ImageSweepSettingsEarlyTerminationUnionAsBanditPolicy(
      item,
    ),
    MedianStoppingPolicy item =>
      ImageSweepSettingsEarlyTerminationUnionAsMedianStoppingPolicy(item),
    TruncationSelectionPolicy item =>
      ImageSweepSettingsEarlyTerminationUnionAsTruncationSelectionPolicy(item),
    Map map => pulumi.decodeObject(
      map,
      ImageSweepSettingsEarlyTerminationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ImageSweepSettingsEarlyTerminationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['policyType']) {
    'Bandit' => ImageSweepSettingsEarlyTerminationUnionAsBanditPolicy(
      BanditPolicy.fromMap(map),
    ),
    'MedianStopping' =>
      ImageSweepSettingsEarlyTerminationUnionAsMedianStoppingPolicy(
        MedianStoppingPolicy.fromMap(map),
      ),
    'TruncationSelection' =>
      ImageSweepSettingsEarlyTerminationUnionAsTruncationSelectionPolicy(
        TruncationSelectionPolicy.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ImageSweepSettingsEarlyTerminationUnion discriminator',
    ),
  };
}

final class const ImageSweepSettingsEarlyTerminationUnionAsBanditPolicy(
  final BanditPolicy value,
) extends ImageSweepSettingsEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {'policyType': 'Bandit', ...value.toMap()};
}

final class const ImageSweepSettingsEarlyTerminationUnionAsMedianStoppingPolicy(
  final MedianStoppingPolicy value,
) extends ImageSweepSettingsEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'MedianStopping',
    ...value.toMap(),
  };
}

final class const ImageSweepSettingsEarlyTerminationUnionAsTruncationSelectionPolicy(
  final TruncationSelectionPolicy value,
) extends ImageSweepSettingsEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'TruncationSelection',
    ...value.toMap(),
  };
}
