// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'category_information_response.dart';
import 'child_configuration_response.dart';

/// Grouped child configuration object.
class const GroupedChildConfigurationsResponse({
  /// Category information.
  required final pulumi.Input<CategoryInformationResponse> categoryInformation,

  /// List of child configurations.
  required final pulumi.Input<List<ChildConfigurationResponse>>
  childConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoryInformation':
          pulumi.Input.mapInputValue<
            CategoryInformationResponse,
            Map<String, dynamic>
          >(categoryInformation, (value) => value.toMap()),
      'childConfigurations':
          pulumi.Input.mapInputValue<
            List<ChildConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            childConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ChildConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoryInformation: pulumi.decodeObjectInput(
        map['categoryInformation'],
        CategoryInformationResponse.fromMap,
      ),
      childConfigurations: pulumi.decodeInput(
        map['childConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, ChildConfigurationResponse.fromMap),
      ),
    );
  }
}
