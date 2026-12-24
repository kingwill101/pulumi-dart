// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomPages resources.
class const CustomPagesState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdOn,
  final pulumi.Input<String?>? description,

  /// Custom page type.
  /// Available values: "1000*errors", "500*errors", "basic*challenge", "country*challenge", "ip*block", "managed*challenge", "ratelimit*block", "under*attack", "waf*block", "waf*challenge".
  final pulumi.Input<String?>? identifier,
  final pulumi.Input<String?>? modifiedOn,
  final pulumi.Input<String?>? previewTarget,
  final pulumi.Input<List<String>?>? requiredTokens,

  /// The custom page state.
  /// Available values: "default", "customized".
  final pulumi.Input<String?>? state,

  /// The URL associated with the custom page.
  final pulumi.Input<String?>? url,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'description': ?description,
      'identifier': ?identifier,
      'modifiedOn': ?modifiedOn,
      'previewTarget': ?previewTarget,
      'requiredTokens': ?requiredTokens,
      'state': ?state,
      'url': ?url,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      previewTarget: pulumi.decodeOptionalInput(
        map['previewTarget'],
        pulumi.decodeString,
      ),
      requiredTokens: pulumi.decodeOptionalInput(
        map['requiredTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
