// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'available_solution_template_version_response.dart';

/// Solution Properties
class const SolutionPropertiesResponse({
  /// List of latest revisions for available solution template versions
  required final pulumi.Input<List<AvailableSolutionTemplateVersionResponse>>
  availableSolutionTemplateVersions,

  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Solution template Id
  required final pulumi.Input<String> solutionTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableSolutionTemplateVersions':
          pulumi.Input.mapInputValue<
            List<AvailableSolutionTemplateVersionResponse>,
            List<Map<String, dynamic>>
          >(
            availableSolutionTemplateVersions,
            (value) =>
                pulumi.Input.encodeList<
                  AvailableSolutionTemplateVersionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'solutionTemplateId': solutionTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableSolutionTemplateVersions: pulumi.decodeInput(
        map['availableSolutionTemplateVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          AvailableSolutionTemplateVersionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      solutionTemplateId: pulumi.decodeInput(
        map['solutionTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
