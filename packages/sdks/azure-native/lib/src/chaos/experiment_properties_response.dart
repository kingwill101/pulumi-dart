import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_data_storage_properties_response.dart';
import 'list_selector_response.dart';
import 'query_selector_response.dart';
import 'step_response.dart';

/// Model that represents the Experiment properties model.
class const ExperimentPropertiesResponse({
  /// Optional customer-managed Storage account where Experiment schema will be stored.
  final pulumi.Input<CustomerDataStoragePropertiesResponse?>?
  customerDataStorage,

  /// Most recent provisioning state for the given experiment resource.
  required final pulumi.Input<String> provisioningState,

  /// List of selectors.
  required final pulumi.Input<List<dynamic>> selectors,

  /// List of steps.
  required final pulumi.Input<List<StepResponse>> steps,
}) {
  /// Typed view of [selectors].
  pulumi.Output<List<ExperimentPropertiesResponseSelectorsUnion>>
  get selectorsValue => selectors
      .toOutput()
      .apply<List<ExperimentPropertiesResponseSelectorsUnion>>(
        (items) =>
            pulumi.decodeList<ExperimentPropertiesResponseSelectorsUnion>(
              items,
              ExperimentPropertiesResponseSelectorsUnion.fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerDataStorage':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerDataStoragePropertiesResponse,
            Map<String, dynamic>
          >(customerDataStorage, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'selectors': selectors,
      'steps':
          pulumi.Input.mapInputValue<
            List<StepResponse>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<StepResponse, Map<String, dynamic>>(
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
        CustomerDataStoragePropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      selectors: pulumi.decodeInput(
        map['selectors'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, StepResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ExperimentPropertiesResponseSelectorsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ExperimentPropertiesResponseSelectorsUnion item => item,
    ListSelectorResponse item =>
      ExperimentPropertiesResponseSelectorsUnionAsListSelectorResponse(item),
    QuerySelectorResponse item =>
      ExperimentPropertiesResponseSelectorsUnionAsQuerySelectorResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ExperimentPropertiesResponseSelectorsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ExperimentPropertiesResponseSelectorsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'List' => ExperimentPropertiesResponseSelectorsUnionAsListSelectorResponse(
      ListSelectorResponse.fromMap(map),
    ),
    'Query' =>
      ExperimentPropertiesResponseSelectorsUnionAsQuerySelectorResponse(
        QuerySelectorResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ExperimentPropertiesResponseSelectorsUnion discriminator',
    ),
  };
}

final class const ExperimentPropertiesResponseSelectorsUnionAsListSelectorResponse(
  final ListSelectorResponse value,
) extends ExperimentPropertiesResponseSelectorsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'List', ...value.toMap()};
}

final class const ExperimentPropertiesResponseSelectorsUnionAsQuerySelectorResponse(
  final QuerySelectorResponse value,
) extends ExperimentPropertiesResponseSelectorsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Query', ...value.toMap()};
}
