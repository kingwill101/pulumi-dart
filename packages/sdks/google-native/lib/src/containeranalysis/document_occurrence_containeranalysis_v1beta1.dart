// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DocumentOccurrence represents an SPDX Document Creation Information section: https://spdx.github.io/spdx-spec/2-document-creation-information/
class const DocumentOccurrenceContaineranalysisV1beta1({
  /// Identify when the SPDX file was originally created. The date is to be specified according to combined date and time in UTC format as specified in ISO 8601 standard
  final pulumi.Input<String?>? createTime,

  /// A field for creators of the SPDX file to provide general comments about the creation of the SPDX file or any other relevant comment not included in the other fields
  final pulumi.Input<String?>? creatorComment,

  /// Identify who (or what, in the case of a tool) created the SPDX file. If the SPDX file was created by an individual, indicate the person's name
  final pulumi.Input<List<String>?>? creators,

  /// A field for creators of the SPDX file content to provide comments to the consumers of the SPDX document
  final pulumi.Input<String?>? documentComment,

  /// Identify any external SPDX documents referenced within this SPDX document
  final pulumi.Input<List<String>?>? externalDocumentRefs,

  /// Identify the current SPDX document which may be referenced in relationships by other files, packages internally and documents externally
  final pulumi.Input<String?>? id,

  /// A field for creators of the SPDX file to provide the version of the SPDX License List used when the SPDX file was created
  final pulumi.Input<String?>? licenseListVersion,

  /// Provide an SPDX document specific namespace as a unique absolute Uniform Resource Identifier (URI) as specified in RFC-3986, with the exception of the ‘#’ delimiter
  final pulumi.Input<String?>? namespace,

  /// Identify name of this document as designated by creator
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'creatorComment': ?creatorComment,
      'creators': ?creators,
      'documentComment': ?documentComment,
      'externalDocumentRefs': ?externalDocumentRefs,
      'id': ?id,
      'licenseListVersion': ?licenseListVersion,
      'namespace': ?namespace,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creatorComment: pulumi.decodeOptionalInput(
        map['creatorComment'],
        pulumi.decodeString,
      ),
      creators: pulumi.decodeOptionalInput(
        map['creators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      documentComment: pulumi.decodeOptionalInput(
        map['documentComment'],
        pulumi.decodeString,
      ),
      externalDocumentRefs: pulumi.decodeOptionalInput(
        map['externalDocumentRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      licenseListVersion: pulumi.decodeOptionalInput(
        map['licenseListVersion'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
