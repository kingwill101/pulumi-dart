// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_tool_label_properties_account_scope_response.dart';
import 'rai_tool_label_properties_project_scopes_item_response.dart';

/// RAI Tool Label properties.
class const RaiToolLabelPropertiesResponse({
  /// Account-level tool label definition.
  final pulumi.Input<RaiToolLabelPropertiesAccountScopeResponse?>? accountScope,

  /// List of project-level tool label definitions.
  final pulumi.Input<List<RaiToolLabelPropertiesProjectScopesItemResponse>?>?
  projectScopes,

  /// The unique tool connection name, e.g., 'Web_Search'.
  required final pulumi.Input<String> toolConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountScope':
          ?pulumi.Input.mapOptionalInputValue<
            RaiToolLabelPropertiesAccountScopeResponse,
            Map<String, dynamic>
          >(accountScope, (value) => value.toMap()),
      'projectScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiToolLabelPropertiesProjectScopesItemResponse>,
            List<Map<String, dynamic>>
          >(
            projectScopes,
            (value) =>
                pulumi.Input.encodeList<
                  RaiToolLabelPropertiesProjectScopesItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolConnectionName': toolConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountScope: pulumi.decodeOptionalObjectInput(
        map['accountScope'],
        RaiToolLabelPropertiesAccountScopeResponse.fromMap,
      ),
      projectScopes: pulumi.decodeOptionalInput(
        map['projectScopes'],
        (value) => pulumi.decodeObjectList(
          value,
          RaiToolLabelPropertiesProjectScopesItemResponse.fromMap,
        ),
      ),
      toolConnectionName: pulumi.decodeInput(
        map['toolConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
