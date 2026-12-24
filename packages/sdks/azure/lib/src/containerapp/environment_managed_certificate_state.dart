// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EnvironmentManagedCertificate resources.
class const EnvironmentManagedCertificateState({
  /// The Container App Managed Environment ID to configure this Managed Certificate on. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? containerAppEnvironmentId,

  /// The domain control validation type for the managed certificate. Possible values are `CNAME` and `HTTP`. Defaults to `HTTP`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The supported validation methods depend on the domain. Azure will validate domain ownership based on the specified method. `HTTP` validation requires an HTTP endpoint at the domain, `CNAME` validation requires DNS CNAME record configuration.
  final pulumi.Input<String?>? domainControlValidation,

  /// The name of the Container Apps Environment Managed Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Subject Name of the Certificate. Must be a valid domain name. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subjectName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The validation token for the managed certificate.
  final pulumi.Input<String?>? validationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppEnvironmentId': ?containerAppEnvironmentId,
      'domainControlValidation': ?domainControlValidation,
      'name': ?name,
      'subjectName': ?subjectName,
      'tags': ?tags,
      'validationToken': ?validationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppEnvironmentId: pulumi.decodeOptionalInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      domainControlValidation: pulumi.decodeOptionalInput(
        map['domainControlValidation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validationToken: pulumi.decodeOptionalInput(
        map['validationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
