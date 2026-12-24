// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_plan.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// The application definition ID to deploy.
  final pulumi.Input<String?>? applicationDefinitionId,

  /// The kind of the managed application to deploy. Possible values are `MarketPlace` and `ServiceCatalog`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? kind,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the target resource group where all the resources deployed by the managed application will reside. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedResourceGroupName,

  /// Specifies the name of the Managed Application. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name and value pairs that define the managed application outputs.
  final pulumi.Input<Map<String, String>?>? outputs,

  /// The parameter values to pass to the Managed Application. This field is a JSON object that allows you to assign parameters to this Managed Application.
  final pulumi.Input<String?>? parameterValues,

  /// One `plan` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ApplicationPlan?>? plan,

  /// The name of the Resource Group where the Managed Application should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDefinitionId': ?applicationDefinitionId,
      'kind': ?kind,
      'location': ?location,
      'managedResourceGroupName': ?managedResourceGroupName,
      'name': ?name,
      'outputs': ?outputs,
      'parameterValues': ?parameterValues,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDefinitionId: pulumi.decodeOptionalInput(
        map['applicationDefinitionId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupName: pulumi.decodeOptionalInput(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        ApplicationPlan.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
