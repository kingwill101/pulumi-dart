// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link_response.dart';

/// The assembly properties definition.
class const AssemblyPropertiesResponse({
  /// The assembly culture.
  final pulumi.Input<String?>? assemblyCulture,

  /// The assembly name.
  required final pulumi.Input<String> assemblyName,

  /// The assembly public key token.
  final pulumi.Input<String?>? assemblyPublicKeyToken,

  /// The assembly version.
  final pulumi.Input<String?>? assemblyVersion,

  /// The artifact changed time.
  final pulumi.Input<String?>? changedTime,
  final pulumi.Input<dynamic>? content,

  /// The content link.
  final pulumi.Input<ContentLinkResponse?>? contentLink,

  /// The content type.
  final pulumi.Input<String?>? contentType,

  /// The artifact creation time.
  final pulumi.Input<String?>? createdTime,
  final pulumi.Input<dynamic>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assemblyCulture': ?assemblyCulture,
      'assemblyName': assemblyName,
      'assemblyPublicKeyToken': ?assemblyPublicKeyToken,
      'assemblyVersion': ?assemblyVersion,
      'changedTime': ?changedTime,
      'content': ?content,
      'contentLink':
          ?pulumi.Input.mapOptionalInputValue<
            ContentLinkResponse,
            Map<String, dynamic>
          >(contentLink, (value) => value.toMap()),
      'contentType': ?contentType,
      'createdTime': ?createdTime,
      'metadata': ?metadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assemblyCulture: pulumi.decodeOptionalInput(
        map['assemblyCulture'],
        pulumi.decodeString,
      ),
      assemblyName: pulumi.decodeInput(
        map['assemblyName'],
        pulumi.decodeString,
      ),
      assemblyPublicKeyToken: pulumi.decodeOptionalInput(
        map['assemblyPublicKeyToken'],
        pulumi.decodeString,
      ),
      assemblyVersion: pulumi.decodeOptionalInput(
        map['assemblyVersion'],
        pulumi.decodeString,
      ),
      changedTime: pulumi.decodeOptionalInput(
        map['changedTime'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], (value) => value),
      contentLink: pulumi.decodeOptionalObjectInput(
        map['contentLink'],
        ContentLinkResponse.fromMap,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
    );
  }
}
