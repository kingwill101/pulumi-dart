// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_profile_identity.dart';
import 'frontdoor_profile_log_scrubbing_rule.dart';

/// Input properties used for looking up and filtering FrontdoorProfile resources.
class const FrontdoorProfileState({
  /// An `identity` block as defined below.
  final pulumi.Input<FrontdoorProfileIdentity?>? identity,

  /// One or more `logScrubbingRule` blocks as defined below.
  ///
  /// &gt; **Note:** When no `logScrubbingRule` blocks are defined, log scrubbing will be automatically `disabled`. When one or more `logScrubbingRule` blocks are present, log scrubbing will be `enabled`.
  final pulumi.Input<List<FrontdoorProfileLogScrubbingRule>?>?
  logScrubbingRules,

  /// Specifies the name of the Front Door Profile. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where this Front Door Profile should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The UUID of this Front Door Profile which will be sent in the HTTP Header as the `X-Azure-FDID` attribute.
  final pulumi.Input<String?>? resourceGuid,

  /// Specifies the maximum response timeout in seconds. Possible values are between `16` and `240` seconds (inclusive). Defaults to `120` seconds.
  final pulumi.Input<int?>? responseTimeoutSeconds,

  /// Specifies the SKU for this Front Door Profile. Possible values include `Standard_AzureFrontDoor` and `Premium_AzureFrontDoor`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? skuName,

  /// Specifies a mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorProfileIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'logScrubbingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontdoorProfileLogScrubbingRule>,
            List<Map<String, dynamic>>
          >(
            logScrubbingRules,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorProfileLogScrubbingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'resourceGuid': ?resourceGuid,
      'responseTimeoutSeconds': ?responseTimeoutSeconds,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FrontdoorProfileIdentity.fromMap,
      ),
      logScrubbingRules: pulumi.decodeOptionalInput(
        map['logScrubbingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontdoorProfileLogScrubbingRule.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptionalInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      responseTimeoutSeconds: pulumi.decodeOptionalInput(
        map['responseTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
