// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_binding_outbound.dart';
import 'get_worker_versions_result_binding_simple.dart';

class const GetWorkerVersionsResultBinding({
  /// Algorithm-specific key parameters. [Learn more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#algorithm).
  required final pulumi.Input<String> algorithm,

  /// List of allowed destination addresses.
  required final pulumi.Input<List<String>> allowedDestinationAddresses,

  /// List of allowed sender addresses.
  required final pulumi.Input<List<String>> allowedSenderAddresses,

  /// ID of the Flagship app to bind to for feature flag evaluation.
  required final pulumi.Input<String> appId,

  /// R2 bucket to bind to.
  required final pulumi.Input<String> bucketName,

  /// Identifier of the certificate to bind to.
  required final pulumi.Input<String> certificateId,

  /// The exported class name of the Durable Object.
  required final pulumi.Input<String> className,

  /// Identifier of the D1 database to bind to.
  required final pulumi.Input<String> databaseId,

  /// The name of the dataset to bind to.
  required final pulumi.Input<String> dataset,

  /// Destination address for the email.
  required final pulumi.Input<String> destinationAddress,

  /// The dispatch namespace the Durable Object script belongs to.
  required final pulumi.Input<String> dispatchNamespace,

  /// Entrypoint to invoke on the target Worker.
  required final pulumi.Input<String> entrypoint,

  /// The environment of the scriptName to bind to.
  required final pulumi.Input<String> environment,

  /// Data format of the key. [Learn more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#format).
  /// Available values: "raw", "pkcs8", "spki", "jwk".
  required final pulumi.Input<String> format,

  /// Identifier of the D1 database to bind to.
  required final pulumi.Input<String> id,

  /// Enables Gateway identity for the binding. Requires network*id to be "cf1:network" and cannot be combined with tunnel*id or an explicit "cf1:vnet:\n\n" network_id.
  /// Available values: "runtime-email-alpha".
  required final pulumi.Input<String> identity,

  /// Name of the Vectorize index to bind to.
  required final pulumi.Input<String> indexName,

  /// The user-chosen instance name. Must exist at deploy time. The worker can search, chat, update, and manage items/jobs on this instance.
  required final pulumi.Input<String> instanceName,

  /// JSON data to use.
  required final pulumi.Input<String> json,

  /// The [jurisdiction](https://developers.cloudflare.com/r2/reference/data-location/#jurisdictional-restrictions) of the R2 bucket.
  /// Available values: "eu", "fedramp", "fedramp-high", "us".
  required final pulumi.Input<String> jurisdiction,

  /// Base64-encoded key data. Required if `format` is "raw", "pkcs8", or "spki".
  required final pulumi.Input<String> keyBase64,

  /// Key data in [JSON Web Key](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#json_web_key) format. Required if `format` is "jwk".
  required final pulumi.Input<String> keyJwk,

  /// A JavaScript variable name for the binding.
  required final pulumi.Input<String> name,

  /// The namespace the instance belongs to. Defaults to "default" if omitted. Customers who don't use namespaces can simply omit this field.
  required final pulumi.Input<String> namespace,

  /// Namespace identifier tag.
  required final pulumi.Input<String> namespaceId,

  /// Identifier of the network to bind to. Use "cf1:network" to select the account's default virtual network at runtime, or "cf1:vnet:\n\n" to select an explicit virtual network in the Worker's account. Mutually exclusive with tunnel_id.
  required final pulumi.Input<String> networkId,

  /// The old name of the inherited binding. If set, the binding will be renamed from `oldName` to `name` in the new version. If not set, the binding will keep the same name between versions.
  required final pulumi.Input<String> oldName,

  /// Outbound worker.
  required final pulumi.Input<GetWorkerVersionsResultBindingOutbound> outbound,

  /// The name of the file containing the data content. Only accepted for `service worker syntax` Workers.
  required final pulumi.Input<String> part,

  /// Name of the Pipeline to bind to.
  required final pulumi.Input<String> pipeline,

  /// Name of the Queue to bind to.
  required final pulumi.Input<String> queueName,

  /// The script where the Durable Object is defined, if it is external to this Worker.
  required final pulumi.Input<String> scriptName,

  /// Name of the secret in the store.
  required final pulumi.Input<String> secretName,

  /// Name of Worker to bind to.
  required final pulumi.Input<String> service,

  /// Identifier of the VPC service to bind to.
  required final pulumi.Input<String> serviceId,

  /// The rate limit configuration.
  required final pulumi.Input<GetWorkerVersionsResultBindingSimple> simple,

  /// ID of the store containing the secret.
  required final pulumi.Input<String> storeId,

  /// ID of a K2 stream owned by the account deploying the Worker.
  required final pulumi.Input<String> stream,

  /// The text value to use.
  required final pulumi.Input<String> text,

  /// UUID of the Cloudflare Tunnel to bind to. Mutually exclusive with network_id.
  required final pulumi.Input<String> tunnelId,

  /// The kind of resource that the binding provides.
  /// Available values: "ai", "ai*search", "ai*search*namespace", "messaging", "analytics*engine", "artifacts", "assets", "browser", "d1", "data*blob", "dispatch*namespace", "durable*object*namespace", "hyperdrive", "inherit", "images", "json", "kv*namespace", "media", "mtls*certificate", "plain*text", "pipelines", "k2", "queue", "ratelimit", "r2*bucket", "secret*text", "send*email", "service", "text*blob", "vectorize", "version*metadata", "secrets*store*secret", "flagship", "secret*key", "workflow", "wasm*module", "vpc*service", "vpc*network", "workerLoader".
  required final pulumi.Input<String> type,

  /// Allowed operations with the key. [Learn more](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/importKey#keyUsages).
  required final pulumi.Input<List<String>> usages,

  /// Identifier for the version to inherit the binding from. This can be a version ID, or the literal "latest" to inherit from the most recently uploaded version, which may not be the deployed version. Defaults to "latest". Only the Workers API version endpoints under `/accounts/{account_id}/workers/workers/{worker_id}/versions` accept a version ID. Other endpoints, including script upload and script version upload, accept only "latest" and reject a version ID with error 10057.
  required final pulumi.Input<String> versionId,

  /// Name of the Workflow to bind to.
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'allowedDestinationAddresses': allowedDestinationAddresses,
      'allowedSenderAddresses': allowedSenderAddresses,
      'appId': appId,
      'bucketName': bucketName,
      'certificateId': certificateId,
      'className': className,
      'databaseId': databaseId,
      'dataset': dataset,
      'destinationAddress': destinationAddress,
      'dispatchNamespace': dispatchNamespace,
      'entrypoint': entrypoint,
      'environment': environment,
      'format': format,
      'id': id,
      'identity': identity,
      'indexName': indexName,
      'instanceName': instanceName,
      'json': json,
      'jurisdiction': jurisdiction,
      'keyBase64': keyBase64,
      'keyJwk': keyJwk,
      'name': name,
      'namespace': namespace,
      'namespaceId': namespaceId,
      'networkId': networkId,
      'oldName': oldName,
      'outbound':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultBindingOutbound,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
      'part': part,
      'pipeline': pipeline,
      'queueName': queueName,
      'scriptName': scriptName,
      'secretName': secretName,
      'service': service,
      'serviceId': serviceId,
      'simple':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultBindingSimple,
            Map<String, dynamic>
          >(simple, (value) => value.toMap()),
      'storeId': storeId,
      'stream': stream,
      'text': text,
      'tunnelId': tunnelId,
      'type': type,
      'usages': usages,
      'versionId': versionId,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      allowedDestinationAddresses: pulumi.decodeInput(
        map['allowedDestinationAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedSenderAddresses: pulumi.decodeInput(
        map['allowedSenderAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      className: pulumi.decodeInput(map['className'], pulumi.decodeString),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      destinationAddress: pulumi.decodeInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      dispatchNamespace: pulumi.decodeInput(
        map['dispatchNamespace'],
        pulumi.decodeString,
      ),
      entrypoint: pulumi.decodeInput(map['entrypoint'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      json: pulumi.decodeInput(map['json'], pulumi.decodeString),
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      keyBase64: pulumi.decodeInput(map['keyBase64'], pulumi.decodeString),
      keyJwk: pulumi.decodeInput(map['keyJwk'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
      oldName: pulumi.decodeInput(map['oldName'], pulumi.decodeString),
      outbound: pulumi.decodeObjectInput(
        map['outbound'],
        GetWorkerVersionsResultBindingOutbound.fromMap,
      ),
      part: pulumi.decodeInput(map['part'], pulumi.decodeString),
      pipeline: pulumi.decodeInput(map['pipeline'], pulumi.decodeString),
      queueName: pulumi.decodeInput(map['queueName'], pulumi.decodeString),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      simple: pulumi.decodeObjectInput(
        map['simple'],
        GetWorkerVersionsResultBindingSimple.fromMap,
      ),
      storeId: pulumi.decodeInput(map['storeId'], pulumi.decodeString),
      stream: pulumi.decodeInput(map['stream'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      usages: pulumi.decodeInput(
        map['usages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
