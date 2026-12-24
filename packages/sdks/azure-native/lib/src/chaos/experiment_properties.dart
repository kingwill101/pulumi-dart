import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_data_storage_properties.dart';
import 'list_selector.dart';
import 'query_selector.dart';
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
  /// Typed view of [selectors].
  pulumi.Output<List<ExperimentPropertiesSelectorsUnion>> get selectorsValue =>
      selectors.toOutput().apply<List<ExperimentPropertiesSelectorsUnion>>(
        (items) => pulumi.decodeList<ExperimentPropertiesSelectorsUnion>(
          items,
          ExperimentPropertiesSelectorsUnion.fromValue,
        ),
      );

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

/// Typed variants selected by the 'type' wire property.
sealed class ExperimentPropertiesSelectorsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ExperimentPropertiesSelectorsUnion item => item,
    ListSelector item => ExperimentPropertiesSelectorsUnionAsListSelector(item),
    QuerySelector item => ExperimentPropertiesSelectorsUnionAsQuerySelector(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      ExperimentPropertiesSelectorsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ExperimentPropertiesSelectorsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'List' => ExperimentPropertiesSelectorsUnionAsListSelector(
      ListSelector.fromMap(map),
    ),
    'Query' => ExperimentPropertiesSelectorsUnionAsQuerySelector(
      QuerySelector.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ExperimentPropertiesSelectorsUnion discriminator',
    ),
  };
}

final class const ExperimentPropertiesSelectorsUnionAsListSelector(
  final ListSelector value,
) extends ExperimentPropertiesSelectorsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'List', ...value.toMap()};
}

final class const ExperimentPropertiesSelectorsUnionAsQuerySelector(
  final QuerySelector value,
) extends ExperimentPropertiesSelectorsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Query', ...value.toMap()};
}
