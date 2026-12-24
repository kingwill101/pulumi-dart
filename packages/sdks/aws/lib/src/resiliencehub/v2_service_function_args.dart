// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resiliencehub_v2_service_function_v2_service_function_args_doc}
/// The set of arguments for V2ServiceFunction.
/// {@endtemplate}
/// {@macro pulumi_resiliencehub_v2_service_function_v2_service_function_args_doc}
class const V2ServiceFunctionArgs({
  /// Criticality level of the service function. Valid values: `PRIMARY`, `SUPPLEMENTAL`.
  required final pulumi.Input<String> criticality,

  /// Description of the service function.
  final pulumi.Input<String?>? description,

  /// Name of the service function.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the service this function belongs to. Changing this value requires creating a new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> serviceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criticality': criticality,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'serviceArn': serviceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criticality: pulumi.decodeInput(map['criticality'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeInput(map['serviceArn'], pulumi.decodeString),
    );
  }
}
