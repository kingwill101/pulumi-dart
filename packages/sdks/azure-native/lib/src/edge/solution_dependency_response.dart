// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Solution Dependency Context
class const SolutionDependencyResponse({
  /// Solution dependencies
  final pulumi.Input<List<SolutionDependencyResponse>?>? dependencies,

  /// Solution Instance Name
  final pulumi.Input<String?>? solutionInstanceName,

  /// Solution Template Version Id
  required final pulumi.Input<String> solutionTemplateVersionId,

  /// Solution Version Id
  required final pulumi.Input<String> solutionVersionId,

  /// Target Id
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<SolutionDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependencies,
            (value) =>
                pulumi.Input.encodeList<
                  SolutionDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'solutionInstanceName': ?solutionInstanceName,
      'solutionTemplateVersionId': solutionTemplateVersionId,
      'solutionVersionId': solutionVersionId,
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependencies: pulumi.decodeOptionalInput(
        map['dependencies'],
        (value) =>
            pulumi.decodeObjectList(value, SolutionDependencyResponse.fromMap),
      ),
      solutionInstanceName: pulumi.decodeOptionalInput(
        map['solutionInstanceName'],
        pulumi.decodeString,
      ),
      solutionTemplateVersionId: pulumi.decodeInput(
        map['solutionTemplateVersionId'],
        pulumi.decodeString,
      ),
      solutionVersionId: pulumi.decodeInput(
        map['solutionVersionId'],
        pulumi.decodeString,
      ),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
