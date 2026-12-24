// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rollout_plan_wave.dart';

/// Input properties used for looking up and filtering RolloutPlan resources.
class const RolloutPlanState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// The location scope of the rollout plan.
  /// Possible values are: `LOCATION_SCOPE_UNSPECIFIED`, `ZONAL`, `REGIONAL`.
  final pulumi.Input<String?>? locationScope,

  /// Name of the resource. Provided by the client when the resource is created.
  /// The name must be 1-63 characters long, and comply with RFC1035.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The waves included in this rollout plan.
  /// Structure is documented below.
  final pulumi.Input<List<RolloutPlanWave>?>? waves,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'locationScope': ?locationScope,
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'waves':
          ?pulumi.Input.mapOptionalInputValue<
            List<RolloutPlanWave>,
            List<Map<String, dynamic>>
          >(
            waves,
            (value) =>
                pulumi.Input.encodeList<RolloutPlanWave, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      locationScope: pulumi.decodeOptionalInput(
        map['locationScope'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      waves: pulumi.decodeOptionalInput(
        map['waves'],
        (value) => pulumi.decodeObjectList(value, RolloutPlanWave.fromMap),
      ),
    );
  }
}
