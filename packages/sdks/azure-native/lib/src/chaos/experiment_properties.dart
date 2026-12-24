// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_data_storage_properties.dart';
import 'step.dart';

/// Model that represents the Experiment properties model.
class const ExperimentProperties({
  /// Optional customer-managed Storage account where Experiment schema will be stored.
  final pulumi.Input<CustomerDataStorageProperties?>? customerDataStorage,

  /// List of selectors.
  required final pulumi.Input<List<dynamic>> selectors,

  /// List of steps.
  required final pulumi.Input<List<Step>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerDataStorage':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerDataStorageProperties,
            Map<String, dynamic>
          >(customerDataStorage, (value) => value.toMap()),
      'selectors': selectors,
      'steps':
          pulumi.Input.mapInputValue<List<Step>, List<Map<String, dynamic>>>(
            steps,
            (value) => pulumi.Input.encodeList<Step, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerDataStorage: pulumi.decodeOptionalObjectInput(
        map['customerDataStorage'],
        CustomerDataStorageProperties.fromMap,
      ),
      selectors: pulumi.decodeInput(
        map['selectors'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, Step.fromMap),
      ),
    );
  }
}
