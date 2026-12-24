// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'direct_line_site_response.dart';

/// The parameters to provide for the Direct Line channel.
class DirectLineChannelPropertiesResponse {
  /// Direct Line embed code of the resource
  final pulumi.Input<String?>? directLineEmbedCode;

  /// The extensionKey1
  final pulumi.Input<String?>? extensionKey1;

  /// The extensionKey2
  final pulumi.Input<String?>? extensionKey2;

  /// The list of Direct Line sites
  final pulumi.Input<List<DirectLineSiteResponse>?>? sites;

  /// Creates a new [DirectLineChannelPropertiesResponse].
  /// [directLineEmbedCode] Direct Line embed code of the resource
  /// [extensionKey1] The extensionKey1
  /// [extensionKey2] The extensionKey2
  /// [sites] The list of Direct Line sites
  new({
    this.directLineEmbedCode,
    pulumi.Input<String?>? extensionKey1,
    pulumi.Input<String?>? extensionKey2,
    this.sites,
  }) : extensionKey1 = extensionKey1 ?? pulumi.Input.fromValue(''),
       extensionKey2 = extensionKey2 ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directLineEmbedCode': ?directLineEmbedCode,
      'extensionKey1': ?extensionKey1,
      'extensionKey2': ?extensionKey2,
      'sites':
          ?pulumi.Input.mapOptionalInputValue<
            List<DirectLineSiteResponse>,
            List<Map<String, dynamic>>
          >(
            sites,
            (value) =>
                pulumi.Input.encodeList<
                  DirectLineSiteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directLineEmbedCode: pulumi.decodeOptionalInput(
        map['directLineEmbedCode'],
        pulumi.decodeString,
      ),
      extensionKey1: pulumi.decodeOptionalInput(
        map['extensionKey1'],
        pulumi.decodeString,
      ),
      extensionKey2: pulumi.decodeOptionalInput(
        map['extensionKey2'],
        pulumi.decodeString,
      ),
      sites: pulumi.decodeOptionalInput(
        map['sites'],
        (value) =>
            pulumi.decodeObjectList(value, DirectLineSiteResponse.fromMap),
      ),
    );
  }
}
