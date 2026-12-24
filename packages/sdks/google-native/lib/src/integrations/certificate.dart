import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_args.dart';
import 'google_cloud_integrations_v1alpha_client_certificate_response.dart';

/// Creates a new certificate. The certificate will be registered to the trawler service and will be encrypted using cloud KMS and stored in Spanner Returns the certificate.
/// Auto-naming is currently not supported for this resource.
class Certificate extends pulumi.CustomResource {
  /// Status of the certificate
  late final pulumi.Output<String> certificateStatus;

  /// Immutable. Credential id that will be used to register with trawler INTERNAL_ONLY
  late final pulumi.Output<String> credentialId;

  /// Description of the certificate
  late final pulumi.Output<String> description;

  /// Name of the certificate
  late final pulumi.Output<String> displayName;
  late final pulumi.Output<String> location;

  /// Auto generated primary key
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> productId;
  late final pulumi.Output<String> project;

  /// Input only. Raw client certificate which would be registered with trawler
  late final pulumi.Output<
    GoogleCloudIntegrationsV1alphaClientCertificateResponse
  >
  rawCertificate;

  /// Immutable. Requestor ID to be used to register certificate with trawler
  late final pulumi.Output<String> requestorId;

  /// The timestamp after which certificate will expire
  late final pulumi.Output<String> validEndTime;

  /// The timestamp after which certificate will be valid
  late final pulumi.Output<String> validStartTime;

  /// Creates a new [Certificate].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Certificate]. {@macro pulumi_integrations_v1alpha_certificate_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Certificate(
    String name, {
    CertificateArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:integrations/v1alpha:Certificate',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'productId', 'project'],
         ).merge(options),
       ) {
    certificateStatus = registerOutput<String>('certificateStatus');
    credentialId = registerOutput<String>('credentialId');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    productId = registerOutput<String>('productId');
    project = registerOutput<String>('project');
    rawCertificate =
        registerOutput<GoogleCloudIntegrationsV1alphaClientCertificateResponse>(
          'rawCertificate',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudIntegrationsV1alphaClientCertificateResponse.fromMap,
          ),
        );
    requestorId = registerOutput<String>('requestorId');
    validEndTime = registerOutput<String>('validEndTime');
    validStartTime = registerOutput<String>('validStartTime');
  }

  /// Creates a typed reference to an existing [Certificate] resource.
  Certificate.reference(String urn)
    : super(
        'google-native:integrations/v1alpha:Certificate',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    certificateStatus = registerOutput<String>('certificateStatus');
    credentialId = registerOutput<String>('credentialId');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    productId = registerOutput<String>('productId');
    project = registerOutput<String>('project');
    rawCertificate =
        registerOutput<GoogleCloudIntegrationsV1alphaClientCertificateResponse>(
          'rawCertificate',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudIntegrationsV1alphaClientCertificateResponse.fromMap,
          ),
        );
    requestorId = registerOutput<String>('requestorId');
    validEndTime = registerOutput<String>('validEndTime');
    validStartTime = registerOutput<String>('validStartTime');
  }
}
