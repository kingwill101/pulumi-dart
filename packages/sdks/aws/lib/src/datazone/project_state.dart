// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_failure_reason.dart';
import 'project_timeouts.dart';

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// Timestamp of when the project was made.
  final pulumi.Input<String?>? createdAt,

  /// Creator of the project.
  final pulumi.Input<String?>? createdBy,

  /// Description of project.
  final pulumi.Input<String?>? description,

  /// Identifier of domain which the project is part of. Must follow the regex of `^dzd[-_][a-zA-Z0-9_-]{1,36}$`.
  final pulumi.Input<String?>? domainIdentifier,

  /// List of error messages if operation cannot be completed.
  final pulumi.Input<List<ProjectFailureReason>?>? failureReasons,

  /// List of glossary terms that can be used in the project. The list cannot be empty or include over 20 values. Each value must follow the regex of `[a-zA-Z0-9_-]{1,36}$`.
  final pulumi.Input<List<String>?>? glossaryTerms,

  /// Timestamp of when the project was last updated.
  final pulumi.Input<String?>? lastUpdatedAt,

  /// Name of the project. Must follow the regex of `^[\w -]+$`. and have a length of at most 64.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Enum that conveys state of project. Can be `ACTIVE`, `DELETING`, or `DELETE_FAILED`.
  final pulumi.Input<String?>? projectStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Optional flag to delete all child entities within the project.
  final pulumi.Input<bool?>? skipDeletionCheck,
  final pulumi.Input<ProjectTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'domainIdentifier': ?domainIdentifier,
      'failureReasons':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectFailureReason>,
            List<Map<String, dynamic>>
          >(
            failureReasons,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectFailureReason,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'glossaryTerms': ?glossaryTerms,
      'lastUpdatedAt': ?lastUpdatedAt,
      'name': ?name,
      'projectStatus': ?projectStatus,
      'region': ?region,
      'skipDeletionCheck': ?skipDeletionCheck,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeOptionalInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      failureReasons: pulumi.decodeOptionalInput(
        map['failureReasons'],
        (value) => pulumi.decodeObjectList(value, ProjectFailureReason.fromMap),
      ),
      glossaryTerms: pulumi.decodeOptionalInput(
        map['glossaryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastUpdatedAt: pulumi.decodeOptionalInput(
        map['lastUpdatedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectStatus: pulumi.decodeOptionalInput(
        map['projectStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDeletionCheck: pulumi.decodeOptionalInput(
        map['skipDeletionCheck'],
        pulumi.decodeBool,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ProjectTimeouts.fromMap,
      ),
    );
  }
}
