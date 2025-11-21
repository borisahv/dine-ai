// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_mobile_home_page_get200_response_organizations_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffMobileHomePageGet200ResponseOrganizationsInner
    extends V1BffMobileHomePageGet200ResponseOrganizationsInner {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final BuiltList<
          V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner>?
      projects;

  factory _$V1BffMobileHomePageGet200ResponseOrganizationsInner(
          [void Function(
                  V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder)?
              updates]) =>
      (new V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder()
            ..update(updates))
          ._build();

  _$V1BffMobileHomePageGet200ResponseOrganizationsInner._(
      {this.id, this.name, this.projects})
      : super._();

  @override
  V1BffMobileHomePageGet200ResponseOrganizationsInner rebuild(
          void Function(
                  V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder toBuilder() =>
      new V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1BffMobileHomePageGet200ResponseOrganizationsInner &&
        id == other.id &&
        name == other.name &&
        projects == other.projects;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, projects.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1BffMobileHomePageGet200ResponseOrganizationsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('projects', projects))
        .toString();
  }
}

class V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder
    implements
        Builder<V1BffMobileHomePageGet200ResponseOrganizationsInner,
            V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder> {
  _$V1BffMobileHomePageGet200ResponseOrganizationsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner>?
      _projects;
  ListBuilder<V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner>
      get projects => _$this._projects ??= new ListBuilder<
          V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner>();
  set projects(
          ListBuilder<
                  V1BffMobileHomePageGet200ResponseOrganizationsInnerProjectsInner>?
              projects) =>
      _$this._projects = projects;

  V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder() {
    V1BffMobileHomePageGet200ResponseOrganizationsInner._defaults(this);
  }

  V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _projects = $v.projects?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(V1BffMobileHomePageGet200ResponseOrganizationsInner other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1BffMobileHomePageGet200ResponseOrganizationsInner;
  }

  @override
  void update(
      void Function(V1BffMobileHomePageGet200ResponseOrganizationsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffMobileHomePageGet200ResponseOrganizationsInner build() => _build();

  _$V1BffMobileHomePageGet200ResponseOrganizationsInner _build() {
    _$V1BffMobileHomePageGet200ResponseOrganizationsInner _$result;
    try {
      _$result = _$v ??
          new _$V1BffMobileHomePageGet200ResponseOrganizationsInner._(
            id: id,
            name: name,
            projects: _projects?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'projects';
        _projects?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1BffMobileHomePageGet200ResponseOrganizationsInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
