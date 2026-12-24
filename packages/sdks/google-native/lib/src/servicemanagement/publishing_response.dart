// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_library_settings_response.dart';
import 'method_settings_response.dart';

/// This message configures the settings for publishing [Google Cloud Client libraries](https://cloud.google.com/apis/docs/cloud-client-libraries) generated from the service config.
class const PublishingResponse({
  /// Used as a tracking tag when collecting data about the APIs developer relations artifacts like docs, packages delivered to package managers, etc. Example: "speech".
  required final pulumi.Input<String> apiShortName,

  /// GitHub teams to be added to CODEOWNERS in the directory in GitHub containing source code for the client libraries for this API.
  required final pulumi.Input<List<String>> codeownerGithubTeams,

  /// A prefix used in sample code when demarking regions to be included in documentation.
  required final pulumi.Input<String> docTagPrefix,

  /// Link to product home page. Example: https://cloud.google.com/asset-inventory/docs/overview
  required final pulumi.Input<String> documentationUri,

  /// GitHub label to apply to issues and pull requests opened for this API.
  required final pulumi.Input<String> githubLabel,

  /// Client library settings. If the same version string appears multiple times in this list, then the last one wins. Settings from earlier settings with the same version string are discarded.
  required final pulumi.Input<List<ClientLibrarySettingsResponse>>
  librarySettings,

  /// A list of API method settings, e.g. the behavior for methods that use the long-running operation pattern.
  required final pulumi.Input<List<MethodSettingsResponse>> methodSettings,

  /// Link to a *public* URI where users can report issues. Example: https://issuetracker.google.com/issues/new?component=190865&template=1161103
  required final pulumi.Input<String> newIssueUri,

  /// For whom the client library is being published.
  required final pulumi.Input<String> organization,

  /// Optional link to proto reference documentation. Example: https://cloud.google.com/pubsub/lite/docs/reference/rpc
  required final pulumi.Input<String> protoReferenceDocumentationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiShortName': apiShortName,
      'codeownerGithubTeams': codeownerGithubTeams,
      'docTagPrefix': docTagPrefix,
      'documentationUri': documentationUri,
      'githubLabel': githubLabel,
      'librarySettings':
          pulumi.Input.mapInputValue<
            List<ClientLibrarySettingsResponse>,
            List<Map<String, dynamic>>
          >(
            librarySettings,
            (value) =>
                pulumi.Input.encodeList<
                  ClientLibrarySettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'methodSettings':
          pulumi.Input.mapInputValue<
            List<MethodSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            methodSettings,
            (value) =>
                pulumi.Input.encodeList<
                  MethodSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'newIssueUri': newIssueUri,
      'organization': organization,
      'protoReferenceDocumentationUri': protoReferenceDocumentationUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiShortName: pulumi.decodeInput(
        map['apiShortName'],
        pulumi.decodeString,
      ),
      codeownerGithubTeams: pulumi.decodeInput(
        map['codeownerGithubTeams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      docTagPrefix: pulumi.decodeInput(
        map['docTagPrefix'],
        pulumi.decodeString,
      ),
      documentationUri: pulumi.decodeInput(
        map['documentationUri'],
        pulumi.decodeString,
      ),
      githubLabel: pulumi.decodeInput(map['githubLabel'], pulumi.decodeString),
      librarySettings: pulumi.decodeInput(
        map['librarySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ClientLibrarySettingsResponse.fromMap,
        ),
      ),
      methodSettings: pulumi.decodeInput(
        map['methodSettings'],
        (value) =>
            pulumi.decodeObjectList(value, MethodSettingsResponse.fromMap),
      ),
      newIssueUri: pulumi.decodeInput(map['newIssueUri'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      protoReferenceDocumentationUri: pulumi.decodeInput(
        map['protoReferenceDocumentationUri'],
        pulumi.decodeString,
      ),
    );
  }
}
