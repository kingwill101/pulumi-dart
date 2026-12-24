// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_task_metadata_admin_response.dart';

/// TaskMetadata are attributes that are associated to every common Task we have.
class const EnterpriseCrmEventbusProtoTaskMetadataResponse({
  /// The new task name to replace the current task if it is deprecated. Otherwise, it is the same as the current task name.
  required final pulumi.Input<String> activeTaskName,
  required final pulumi.Input<
    List<EnterpriseCrmEventbusProtoTaskMetadataAdminResponse>
  >
  admins,
  required final pulumi.Input<String> category,

  /// The Code Search link to the Task Java file.
  required final pulumi.Input<String> codeSearchLink,

  /// Controls whether JSON workflow parameters are validated against provided schemas before and/or after this task's execution.
  required final pulumi.Input<String> defaultJsonValidationOption,

  /// Contains the initial configuration of the task with default values set. For now, The string should be compatible to an ASCII-proto format.
  required final pulumi.Input<String> defaultSpec,

  /// In a few sentences, describe the purpose and usage of the task.
  required final pulumi.Input<String> description,

  /// The string name to show on the task list on the Workflow editor screen. This should be a very short, one to two words name for the task. (e.g. "Send Mail")
  required final pulumi.Input<String> descriptiveName,

  /// Snippet of markdown documentation to embed in the RHP for this task.
  required final pulumi.Input<String> docMarkdown,
  required final pulumi.Input<String> externalCategory,

  /// Sequence with which the task in specific category to be displayed in task discovery panel for external users.
  required final pulumi.Input<int> externalCategorySequence,

  /// External-facing documention embedded in the RHP for this task.
  required final pulumi.Input<String> externalDocHtml,

  /// Doc link for external-facing documentation (separate from g3doc).
  required final pulumi.Input<String> externalDocLink,

  /// DEPRECATED: Use external_doc_html.
  required final pulumi.Input<String> externalDocMarkdown,

  /// URL to the associated G3 Doc for the task if available
  required final pulumi.Input<String> g3DocLink,

  /// URL to gstatic image icon for this task. This icon shows up on the task list panel along with the task name in the Workflow Editor screen. Use the 24p, 2x, gray color icon image format.
  required final pulumi.Input<String> iconLink,

  /// The deprecation status of the current task. Default value is false;
  required final pulumi.Input<bool> isDeprecated,

  /// The actual class name or the annotated name of the task. Task Author should initialize this field with value from the getName() method of the Task class.
  required final pulumi.Input<String> name,

  /// External-facing documention for standalone IP in pantheon embedded in the RHP for this task. Non null only if different from external_doc_html
  required final pulumi.Input<String> standaloneExternalDocHtml,

  /// Allows author to indicate if the task is ready to use or not. If not set, then it will default to INACTIVE.
  required final pulumi.Input<String> status,
  required final pulumi.Input<String> system,

  /// A set of tags that pertain to a particular task. This can be used to improve the searchability of tasks with several names ("REST Caller" vs. "Call REST Endpoint") or to help users find tasks based on related words.
  required final pulumi.Input<List<String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeTaskName': activeTaskName,
      'admins':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoTaskMetadataAdminResponse>,
            List<Map<String, dynamic>>
          >(
            admins,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoTaskMetadataAdminResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'category': category,
      'codeSearchLink': codeSearchLink,
      'defaultJsonValidationOption': defaultJsonValidationOption,
      'defaultSpec': defaultSpec,
      'description': description,
      'descriptiveName': descriptiveName,
      'docMarkdown': docMarkdown,
      'externalCategory': externalCategory,
      'externalCategorySequence': externalCategorySequence,
      'externalDocHtml': externalDocHtml,
      'externalDocLink': externalDocLink,
      'externalDocMarkdown': externalDocMarkdown,
      'g3DocLink': g3DocLink,
      'iconLink': iconLink,
      'isDeprecated': isDeprecated,
      'name': name,
      'standaloneExternalDocHtml': standaloneExternalDocHtml,
      'status': status,
      'system': system,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeTaskName: pulumi.decodeInput(
        map['activeTaskName'],
        pulumi.decodeString,
      ),
      admins: pulumi.decodeInput(
        map['admins'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoTaskMetadataAdminResponse.fromMap,
        ),
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      codeSearchLink: pulumi.decodeInput(
        map['codeSearchLink'],
        pulumi.decodeString,
      ),
      defaultJsonValidationOption: pulumi.decodeInput(
        map['defaultJsonValidationOption'],
        pulumi.decodeString,
      ),
      defaultSpec: pulumi.decodeInput(map['defaultSpec'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      descriptiveName: pulumi.decodeInput(
        map['descriptiveName'],
        pulumi.decodeString,
      ),
      docMarkdown: pulumi.decodeInput(map['docMarkdown'], pulumi.decodeString),
      externalCategory: pulumi.decodeInput(
        map['externalCategory'],
        pulumi.decodeString,
      ),
      externalCategorySequence: pulumi.decodeInput(
        map['externalCategorySequence'],
        pulumi.decodeInt,
      ),
      externalDocHtml: pulumi.decodeInput(
        map['externalDocHtml'],
        pulumi.decodeString,
      ),
      externalDocLink: pulumi.decodeInput(
        map['externalDocLink'],
        pulumi.decodeString,
      ),
      externalDocMarkdown: pulumi.decodeInput(
        map['externalDocMarkdown'],
        pulumi.decodeString,
      ),
      g3DocLink: pulumi.decodeInput(map['g3DocLink'], pulumi.decodeString),
      iconLink: pulumi.decodeInput(map['iconLink'], pulumi.decodeString),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      standaloneExternalDocHtml: pulumi.decodeInput(
        map['standaloneExternalDocHtml'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      system: pulumi.decodeInput(map['system'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
