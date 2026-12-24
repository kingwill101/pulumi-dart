// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_delegated_prefix_mode.dart';
import 'public_delegated_prefix_public_delegated_sub_prefix.dart';

/// {@template pulumi_compute_alpha_public_delegated_prefix_args_doc}
/// The set of arguments for PublicDelegatedPrefix.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_public_delegated_prefix_args_doc}
class const PublicDelegatedPrefixArgs({
  /// The allocatable prefix length supported by this public delegated prefix. This field is optional and cannot be set for prefixes in DELEGATION mode. It cannot be set for IPv4 prefixes either, and it always defaults to 32.
  final pulumi.Input<int?>? allocatablePrefixLength,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// The IP address range, in CIDR format, represented by this public delegated prefix.
  final pulumi.Input<String?>? ipCidrRange,

  /// If true, the prefix will be live migrated.
  final pulumi.Input<bool?>? isLiveMigration,

  /// The public delegated prefix mode for IPv6 only.
  final pulumi.Input<PublicDelegatedPrefixMode?>? mode,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The URL of parent prefix. Either PublicAdvertisedPrefix or PublicDelegatedPrefix.
  final pulumi.Input<String?>? parentPrefix,
  final pulumi.Input<String?>? project,

  /// The list of sub public delegated prefixes that exist for this public delegated prefix.
  final pulumi.Input<List<PublicDelegatedPrefixPublicDelegatedSubPrefix>?>?
  publicDelegatedSubPrefixs,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatablePrefixLength': ?allocatablePrefixLength,
      'description': ?description,
      'ipCidrRange': ?ipCidrRange,
      'isLiveMigration': ?isLiveMigration,
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            PublicDelegatedPrefixMode,
            String
          >(mode, (value) => value.wireValue),
      'name': ?name,
      'parentPrefix': ?parentPrefix,
      'project': ?project,
      'publicDelegatedSubPrefixs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PublicDelegatedPrefixPublicDelegatedSubPrefix>,
            List<Map<String, dynamic>>
          >(
            publicDelegatedSubPrefixs,
            (value) =>
                pulumi.Input.encodeList<
                  PublicDelegatedPrefixPublicDelegatedSubPrefix,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': region,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatablePrefixLength: pulumi.decodeOptionalInput(
        map['allocatablePrefixLength'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipCidrRange: pulumi.decodeOptionalInput(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      isLiveMigration: pulumi.decodeOptionalInput(
        map['isLiveMigration'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        PublicDelegatedPrefixMode.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentPrefix: pulumi.decodeOptionalInput(
        map['parentPrefix'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publicDelegatedSubPrefixs: pulumi.decodeOptionalInput(
        map['publicDelegatedSubPrefixs'],
        (value) => pulumi.decodeObjectList(
          value,
          PublicDelegatedPrefixPublicDelegatedSubPrefix.fromMap,
        ),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
