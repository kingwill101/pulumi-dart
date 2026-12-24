// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_library_settings.dart';
import 'method_settings.dart';
import 'publishing_organization.dart';

/// This message configures the settings for publishing [Google Cloud Client libraries](https://cloud.google.com/apis/docs/cloud-client-libraries) generated from the service config.
class const Publishing({
  /// Used as a tracking tag when collecting data about the APIs developer relations artifacts like docs, packages delivered to package managers, etc. Example: "speech".
  final pulumi.Input<String?>? apiShortName,

  /// GitHub teams to be added to CODEOWNERS in the directory in GitHub containing source code for the client libraries for this API.
  final pulumi.Input<List<String>?>? codeownerGithubTeams,

  /// A prefix used in sample code when demarking regions to be included in documentation.
  final pulumi.Input<String?>? docTagPrefix,

  /// Link to product home page. Example: https://cloud.google.com/asset-inventory/docs/overview
  final pulumi.Input<String?>? documentationUri,

  /// GitHub label to apply to issues and pull requests opened for this API.
  final pulumi.Input<String?>? githubLabel,

  /// Client library settings. If the same version string appears multiple times in this list, then the last one wins. Settings from earlier settings with the same version string are discarded.
  final pulumi.Input<List<ClientLibrarySettings>?>? librarySettings,

  /// A list of API method settings, e.g. the behavior for methods that use the long-running operation pattern.
  final pulumi.Input<List<MethodSettings>?>? methodSettings,

  /// Link to a *public* URI where users can report issues. Example: https://issuetracker.google.com/issues/new?component=190865&template=1161103
  final pulumi.Input<String?>? newIssueUri,

  /// For whom the client library is being published.
  final pulumi.Input<PublishingOrganization?>? organization,

  /// Optional link to proto reference documentation. Example: https://cloud.google.com/pubsub/lite/docs/reference/rpc
  final pulumi.Input<String?>? protoReferenceDocumentationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiShortName': ?apiShortName,
      'codeownerGithubTeams': ?codeownerGithubTeams,
      'docTagPrefix': ?docTagPrefix,
      'documentationUri': ?documentationUri,
      'githubLabel': ?githubLabel,
      'librarySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClientLibrarySettings>,
            List<Map<String, dynamic>>
          >(
            librarySettings,
            (value) =>
                pulumi.Input.encodeList<
                  ClientLibrarySettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'methodSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<MethodSettings>,
            List<Map<String, dynamic>>
          >(
            methodSettings,
            (value) =>
                pulumi.Input.encodeList<MethodSettings, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'newIssueUri': ?newIssueUri,
      'organization':
          ?pulumi.Input.mapOptionalInputValue<PublishingOrganization, String>(
            organization,
            (value) => value.wireValue,
          ),
      'protoReferenceDocumentationUri': ?protoReferenceDocumentationUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiShortName: pulumi.decodeOptionalInput(
        map['apiShortName'],
        pulumi.decodeString,
      ),
      codeownerGithubTeams: pulumi.decodeOptionalInput(
        map['codeownerGithubTeams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      docTagPrefix: pulumi.decodeOptionalInput(
        map['docTagPrefix'],
        pulumi.decodeString,
      ),
      documentationUri: pulumi.decodeOptionalInput(
        map['documentationUri'],
        pulumi.decodeString,
      ),
      githubLabel: pulumi.decodeOptionalInput(
        map['githubLabel'],
        pulumi.decodeString,
      ),
      librarySettings: pulumi.decodeOptionalInput(
        map['librarySettings'],
        (value) =>
            pulumi.decodeObjectList(value, ClientLibrarySettings.fromMap),
      ),
      methodSettings: pulumi.decodeOptionalInput(
        map['methodSettings'],
        (value) => pulumi.decodeObjectList(value, MethodSettings.fromMap),
      ),
      newIssueUri: pulumi.decodeOptionalInput(
        map['newIssueUri'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeEnumOptionalInput(
        map['organization'],
        PublishingOrganization.fromValue,
      ),
      protoReferenceDocumentationUri: pulumi.decodeOptionalInput(
        map['protoReferenceDocumentationUri'],
        pulumi.decodeString,
      ),
    );
  }
}
