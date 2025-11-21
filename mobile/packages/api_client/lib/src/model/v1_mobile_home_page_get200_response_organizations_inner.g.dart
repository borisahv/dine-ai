// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_mobile_home_page_get200_response_organizations_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1MobileHomePageGet200ResponseOrganizationsInner
    extends V1MobileHomePageGet200ResponseOrganizationsInner {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final BuiltList<
      V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner>? projects;

  factory _$V1MobileHomePageGet200ResponseOrganizationsInner(
          [void Function(
                  V1MobileHomePageGet200ResponseOrganizationsInnerBuilder)?
              updates]) =>
      (new V1MobileHomePageGet200ResponseOrganizationsInnerBuilder()
            ..update(updates))
          ._build();

  _$V1MobileHomePageGet200ResponseOrganizationsInner._(
      {this.id, this.name, this.projects})
      : super._();

  @override
  V1MobileHomePageGet200ResponseOrganizationsInner rebuild(
          void Function(V1MobileHomePageGet200ResponseOrganizationsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  V1MobileHomePageGet200ResponseOrganizationsInnerBuilder toBuilder() =>
      new V1MobileHomePageGet200ResponseOrganizationsInnerBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is V1MobileHomePageGet200ResponseOrganizationsInner &&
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
            r'V1MobileHomePageGet200ResponseOrganizationsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('projects', projects))
        .toString();
  }
}

class V1MobileHomePageGet200ResponseOrganizationsInnerBuilder
    implements
        Builder<V1MobileHomePageGet200ResponseOrganizationsInner,
            V1MobileHomePageGet200ResponseOrganizationsInnerBuilder> {
  _$V1MobileHomePageGet200ResponseOrganizationsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner>?
      _projects;
  ListBuilder<V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner>
      get projects => _$this._projects ??= new ListBuilder<
          V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner>();
  set projects(
          ListBuilder<
                  V1MobileHomePageGet200ResponseOrganizationsInnerProjectsInner>?
              projects) =>
      _$this._projects = projects;

  V1MobileHomePageGet200ResponseOrganizationsInnerBuilder() {
    V1MobileHomePageGet200ResponseOrganizationsInner._defaults(this);
  }

  V1MobileHomePageGet200ResponseOrganizationsInnerBuilder get _$this {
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
  void replace(V1MobileHomePageGet200ResponseOrganizationsInner other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$V1MobileHomePageGet200ResponseOrganizationsInner;
  }

  @override
  void update(
      void Function(V1MobileHomePageGet200ResponseOrganizationsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1MobileHomePageGet200ResponseOrganizationsInner build() => _build();

  _$V1MobileHomePageGet200ResponseOrganizationsInner _build() {
    _$V1MobileHomePageGet200ResponseOrganizationsInner _$result;
    try {
      _$result = _$v ??
          new _$V1MobileHomePageGet200ResponseOrganizationsInner._(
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
            r'V1MobileHomePageGet200ResponseOrganizationsInner',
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
