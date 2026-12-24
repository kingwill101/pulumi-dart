// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExperimentStepBranchAction({
  /// The type of action that should be added to the experiment. Possible values are `continuous`, `delay` and `discrete`.
  required final pulumi.Input<String> actionType,

  /// An ISO8601 formatted string specifying the duration for a `delay` or `continuous` action.
  final pulumi.Input<String?>? duration,

  /// A key-value map of additional parameters to configure the action. The values that are accepted by this depend on the `urn` i.e. the capability/fault that is applied. Possible parameter values can be found in this [documentation](https://learn.microsoft.com/azure/chaos-studio/chaos-studio-fault-library)
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the Selector to which this action should apply to. This must be specified if the `actionType` is `continuous` or `discrete`.
  final pulumi.Input<String?>? selectorName,

  /// The Unique Resource Name of the action, this value is provided by the `azure.chaosstudio.Capability` resource e.g. `azurerm_chaos_studio_capability.example.urn`. This must be specified if the `actionType` is `continuous` or `discrete`.
  final pulumi.Input<String?>? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'duration': ?duration,
      'parameters': ?parameters,
      'selectorName': ?selectorName,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selectorName: pulumi.decodeOptionalInput(
        map['selectorName'],
        pulumi.decodeString,
      ),
      urn: pulumi.decodeOptionalInput(map['urn'], pulumi.decodeString),
    );
  }
}
