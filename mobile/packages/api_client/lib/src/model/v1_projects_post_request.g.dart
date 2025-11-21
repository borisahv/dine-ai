// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_projects_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1ProjectsPostRequest extends V1ProjectsPostRequest {
  @override
  final String? name;
  @override
  final String? organizationId;

  factory _$V1ProjectsPostRequest(
          [void Function(V1ProjectsPostRequestBuilder)? updates]) =>
      (new V1ProjectsPostRequestBuilder()..update(updates))._build();

  _$V1ProjectsPostRequest._({this.name, this.organizationId}) : super._();

  @override
  V1ProjectsPostRequest rebuild(
          void Function(V1ProjectsPostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1ProjectsPostRequestBuilder toBuilder() =>
      new V1ProjectsPostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1ProjectsPostRequest &&
        name == other.name &&
        organizationId == other.organizationId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, organizationId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'V1ProjectsPostRequest')
          ..add('name', name)
          ..add('organizationId', organizationId))
        .toString();
  }
}

class V1ProjectsPostRequestBuilder
    implements Builder<V1ProjectsPostRequest, V1ProjectsPostRequestBuilder> {
  _$V1ProjectsPostRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _organizationId;
  String? get organizationId => _$this._organizationId;
  set organizationId(String? organizationId) =>
      _$this._organizationId = organizationId;

  V1ProjectsPostRequestBuilder() {
    V1ProjectsPostRequest._defaults(this);
  }

  V1ProjectsPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _organizationId = $v.organizationId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1ProjectsPostRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1ProjectsPostRequest;
  }

  @override
  void update(void Function(V1ProjectsPostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  V1ProjectsPostRequest build() => _build();

  _$V1ProjectsPostRequest _build() {
    final _$result = _$v ??
        new _$V1ProjectsPostRequest._(
          name: name,
          organizationId: organizationId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
