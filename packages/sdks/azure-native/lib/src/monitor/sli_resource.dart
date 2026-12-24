// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amw_account.dart';
import 'baseline_properties.dart';
import 'sli_properties.dart';

/// Defines the root level properties of an SLI resource.
class const SliResource({
  /// Defines the SLO baseline associated with the SLI.
  required final pulumi.Input<BaselineProperties> baselineProperties,

  /// Specifies the category of the SLI, used to classify signals such as Availability and Latency.
  required final pulumi.Input<dynamic> category,

  /// A user-provided description of the SLI, with a maximum length of 1000 characters.
  required final pulumi.Input<String> description,

  /// Destination AMW accounts.
  required final pulumi.Input<List<AmwAccount>> destinationAmwAccounts,

  /// A flag to determine whether alert is enabled.
  required final pulumi.Input<bool> enableAlert,

  /// Determines how the SLI is evaluated—either based on request counts or time windows.
  required final pulumi.Input<dynamic> evaluationType,

  /// Defines the SLI properties associated with the SLI.
  required final pulumi.Input<SliProperties> sliProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineProperties':
          pulumi.Input.mapInputValue<BaselineProperties, Map<String, dynamic>>(
            baselineProperties,
            (value) => value.toMap(),
          ),
      'category': category,
      'description': description,
      'destinationAmwAccounts':
          pulumi.Input.mapInputValue<
            List<AmwAccount>,
            List<Map<String, dynamic>>
          >(
            destinationAmwAccounts,
            (value) =>
                pulumi.Input.encodeList<AmwAccount, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'enableAlert': enableAlert,
      'evaluationType': evaluationType,
      'sliProperties':
          pulumi.Input.mapInputValue<SliProperties, Map<String, dynamic>>(
            sliProperties,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineProperties: pulumi.decodeObjectInput(
        map['baselineProperties'],
        BaselineProperties.fromMap,
      ),
      category: pulumi.decodeInput(map['category'], (value) => value),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      destinationAmwAccounts: pulumi.decodeInput(
        map['destinationAmwAccounts'],
        (value) => pulumi.decodeObjectList(value, AmwAccount.fromMap),
      ),
      enableAlert: pulumi.decodeInput(map['enableAlert'], pulumi.decodeBool),
      evaluationType: pulumi.decodeInput(
        map['evaluationType'],
        (value) => value,
      ),
      sliProperties: pulumi.decodeObjectInput(
        map['sliProperties'],
        SliProperties.fromMap,
      ),
    );
  }
}
