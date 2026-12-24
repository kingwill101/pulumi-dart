// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datazone_get_environment_blueprint_get_environment_blueprint_args_doc}
/// Arguments for getEnvironmentBlueprint.
/// {@endtemplate}
/// {@macro pulumi_datazone_get_environment_blueprint_get_environment_blueprint_args_doc}
class const GetEnvironmentBlueprintArgs({
  /// ID of the domain.
  required final pulumi.Input<String> domainId,

  /// Whether the blueprint is managed by Amazon DataZone.
  required final pulumi.Input<bool> managed,

  /// Name of the blueprint.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': domainId,
      'managed': managed,
      'name': name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
      managed: pulumi.decodeInput(map['managed'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
