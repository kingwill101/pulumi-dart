import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token_compute_identity.dart';
import 'managed_compute_identity.dart';

/// Monitor serverless spark compute definition.
class const MonitorServerlessSparkCompute({
  /// [Required] The identity scheme leveraged to by the spark jobs running on serverless Spark.
  required final pulumi.Input<dynamic> computeIdentity,

  /// Monitor compute type enum.
  /// Expected value is 'ServerlessSpark'.
  required final pulumi.Input<String> computeType,

  /// [Required] The instance type running the Spark job.
  required final pulumi.Input<String> instanceType,

  /// [Required] The Spark runtime version.
  required final pulumi.Input<String> runtimeVersion,
}) {
  /// Typed view of [computeIdentity].
  pulumi.Output<MonitorServerlessSparkComputeComputeIdentityUnion>
  get computeIdentityValue => pulumi
      .decodeUnionInput<MonitorServerlessSparkComputeComputeIdentityUnion>(
        computeIdentity,
        MonitorServerlessSparkComputeComputeIdentityUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeIdentity': computeIdentity,
      'computeType': computeType,
      'instanceType': instanceType,
      'runtimeVersion': runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeIdentity: pulumi.decodeInput(
        map['computeIdentity'],
        (value) => value,
      ),
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'computeIdentityType' wire property.
sealed class MonitorServerlessSparkComputeComputeIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MonitorServerlessSparkComputeComputeIdentityUnion item => item,
    AmlTokenComputeIdentity item =>
      MonitorServerlessSparkComputeComputeIdentityUnionAsAmlTokenComputeIdentity(
        item,
      ),
    ManagedComputeIdentity item =>
      MonitorServerlessSparkComputeComputeIdentityUnionAsManagedComputeIdentity(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MonitorServerlessSparkComputeComputeIdentityUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MonitorServerlessSparkComputeComputeIdentityUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['computeIdentityType']) {
    'AmlToken' =>
      MonitorServerlessSparkComputeComputeIdentityUnionAsAmlTokenComputeIdentity(
        AmlTokenComputeIdentity.fromMap(map),
      ),
    'ManagedIdentity' =>
      MonitorServerlessSparkComputeComputeIdentityUnionAsManagedComputeIdentity(
        ManagedComputeIdentity.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MonitorServerlessSparkComputeComputeIdentityUnion discriminator',
    ),
  };
}

final class const MonitorServerlessSparkComputeComputeIdentityUnionAsAmlTokenComputeIdentity(
  final AmlTokenComputeIdentity value,
) extends MonitorServerlessSparkComputeComputeIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeIdentityType': 'AmlToken',
    ...value.toMap(),
  };
}

final class const MonitorServerlessSparkComputeComputeIdentityUnionAsManagedComputeIdentity(
  final ManagedComputeIdentity value,
) extends MonitorServerlessSparkComputeComputeIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'computeIdentityType': 'ManagedIdentity',
    ...value.toMap(),
  };
}
