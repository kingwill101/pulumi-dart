// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_shares_result_resource.dart';

class const GetSharesResult({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// The display name of an account.
  required final pulumi.Input<String> accountName,

  /// The number of recipients in the 'associated' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  required final pulumi.Input<int> associatedRecipientCount,

  /// The number of recipients in the 'associating' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  required final pulumi.Input<int> associatingRecipientCount,

  /// When the object was created.
  required final pulumi.Input<String> created,

  /// The number of recipients in the 'disassociated' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  required final pulumi.Input<int> disassociatedRecipientCount,

  /// The number of recipients in the 'disassociating' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  required final pulumi.Input<int> disassociatingRecipientCount,

  /// Share identifier tag.
  required final pulumi.Input<String> id,

  /// Available values: "sent", "received".
  required final pulumi.Input<String> kind,

  /// When the object was last modified.
  required final pulumi.Input<String> modified,

  /// The name of the share.
  required final pulumi.Input<String> name,

  /// Organization identifier.
  required final pulumi.Input<String> organizationId,

  /// A list of resources that are part of the share. This field is only included when requested via the 'include_resources' parameter.
  required final pulumi.Input<List<GetSharesResultResource>> resources,

  /// Available values: "active", "deleting", "deleted".
  required final pulumi.Input<String> status,

  /// Tags associated with the share. Included in create and update responses when tags are supplied, and in read responses when the `includeTagsFrom` parameter is set.
  required final pulumi.Input<Map<String, String>> tags,

  /// Available values: "account", "organization".
  required final pulumi.Input<String> targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'accountName': accountName,
      'associatedRecipientCount': associatedRecipientCount,
      'associatingRecipientCount': associatingRecipientCount,
      'created': created,
      'disassociatedRecipientCount': disassociatedRecipientCount,
      'disassociatingRecipientCount': disassociatingRecipientCount,
      'id': id,
      'kind': kind,
      'modified': modified,
      'name': name,
      'organizationId': organizationId,
      'resources':
          pulumi.Input.mapInputValue<
            List<GetSharesResultResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetSharesResultResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
      'tags': tags,
      'targetType': targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      associatedRecipientCount: pulumi.decodeInput(
        map['associatedRecipientCount'],
        pulumi.decodeInt,
      ),
      associatingRecipientCount: pulumi.decodeInput(
        map['associatingRecipientCount'],
        pulumi.decodeInt,
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      disassociatedRecipientCount: pulumi.decodeInput(
        map['disassociatedRecipientCount'],
        pulumi.decodeInt,
      ),
      disassociatingRecipientCount: pulumi.decodeInput(
        map['disassociatingRecipientCount'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, GetSharesResultResource.fromMap),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
    );
  }
}
