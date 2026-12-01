^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Changelog for package autoware_cmake
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

1.5.0 (2026-12-01)
------------------
* fix(autoware_cmake): skip INTERFACE libraries in the library export and install (`#54 <https://github.com/autowarefoundation/autoware_cmake/issues/54>`_)
* feat(autoware_cmake): export libraries as CMake targets with EXPORT_LIBRARY_TARGETS (`#53 <https://github.com/autowarefoundation/autoware_cmake/issues/53>`_)
  * feat(autoware_cmake): export libraries as CMake targets with EXPORT_LIBRARY_TARGETS
  Add the opt-in flag EXPORT_LIBRARY_TARGETS to autoware_ament_auto_package(). With the flag, the macro installs the libraries with an export set and calls ament_export_targets(), as `ament/ament_cmake#455 <https://github.com/ament/ament_cmake/issues/455>`_ does for ament_auto_package(). The include folder that ament_auto_add_library() adds becomes a build path and an install path, so that install(EXPORT) accepts it. A package can add more targets to the export through ${PROJECT_NAME}_TARGETS.
  The classic export with ament_export_libraries() stays, so code that reads <pkg>_LIBRARIES keeps working. Without the flag, the macro behaves as before.
  * fix(autoware_cmake): keep system headers and catch build-only dependencies in the target export
  With EXPORT_LIBRARY_TARGETS, the macro now:
  - marks the installed include folder as a system folder for consumers. mrt_cmake_modules sets CMAKE_NO_SYSTEM_FROM_IMPORTED, so imported targets alone gave -I, and warnings in exported headers became errors.
  - adds the installed include folder with INCLUDES DESTINATION, and keeps the source include folder for the build only, also with a trailing slash.
  - stops when an exported library links a dependency that package.xml lists only as a build dependency, because consumers would not find its targets.
  - warns when there is nothing to export, and passes HAS_LIBRARY_TARGET to ament_export_targets().
  - decides the scoped or plain include install folder once.
  The README now lists the differences from `ament/ament_cmake#455 <https://github.com/ament/ament_cmake/issues/455>`_, says that the classic variables of downstream packages change, and describes the effects on compile options and on --symlink-install.
  * test(autoware_cmake): build and link packages that use EXPORT_LIBRARY_TARGETS
  The test builds and installs two producer packages with the flag, one with the scoped include folder and an extra exported target. A consumer links them through ament_auto and through the exported targets, with CMAKE_NO_SYSTEM_FROM_IMPORTED and -Werror, and runs both executables. A producer with a build-only dependency must stop at configure time.
  The test packages keep their manifest as package.xml.in, so that colcon and rosdep do not find them in the workspace.
  * fix(autoware_cmake): put the installed include folder first in the target export
  INCLUDES DESTINATION added the installed include folder after the include folders of the dependencies. A consumer could then compile against an older copy of the same headers from a folder that a dependency exports, for example /opt/ros, and link the new library. The macro now puts the installed folder first itself.
  Also:
  - check the library list with its value, so that an undefined list does not trigger the build-only dependency check.
  - cover an include folder with a trailing slash in the test.
  - correct the README sentence about the classic variables of downstream packages.
  - fix the line length and the spell check of the test files.
  * test(autoware_cmake): make the export test self-contained and cover the classic export
  The test producers depended on rcutils. autoware_cmake enables no compiler language, so find_package(rcutils) printed "Package 'rcutils' exports library 'dl' which couldn't be found" in every build of autoware_cmake on Humble and Jazzy. The producers now depend on each other.
  The test also covers three more promises of the flag:
  - A third consumer executable links the classic <pkg>_LIBRARIES and <pkg>_INCLUDE_DIRS.
  - A new producer without the flag must install its library.
  - The scoped header has an unused parameter, so the test checks the scoped system folder.
  * docs(autoware_cmake): state the limits of the include order and the system headers
  The installed include folder comes first, but it is a system include folder. A consumer with CMAKE_NO_SYSTEM_FROM_IMPORTED gets the folders of the dependencies as normal include folders, and the compiler searches those first.
  The README now says that a plain ament_target_dependencies() call gave normal headers before, explains the classic variables one level downstream with packages A and B, and names USE_SCOPED_HEADER_INSTALL_DIR.
  * docs(autoware_cmake): correct two README sentences about downstream packages
  B_LIBRARIES holds the file list of the dependencies of A too when a consumer finds B before A, so the README no longer says that the targets replace that list. The sentence about normal headers now names the missing SYSTEM keyword.
  ---------
* Contributors: Mete Fatih Cırıt

1.4.0 (2026-06-23)
------------------
* fix(autoware_cmake): remove workaround, fixed in https://github.com/ros2/tinyxml2_vendor/pull/23 (`#30 <https://github.com/autowarefoundation/autoware_cmake/issues/30>`_)
* Contributors: Esteve Fernandez

1.3.0 (2026-06-11)
------------------
* fix: disable Eigen OpenMP parallelism to prevent callback starvation (`#42 <https://github.com/autowarefoundation/autoware_cmake/issues/42>`_)
  * fix: disable Eigen OpenMP parallelism to prevent callback starvation
  * add cspell ignore for EIGEN_DONT_PARALLELIZE
  ---------
* Contributors: iwatake

1.2.0 (2026-04-09)
------------------
* feat(autoware_cmake): support USE_SCOPED_HEADER_INSTALL_DIR in autoware_ament_auto_package (`#40 <https://github.com/autowarefoundation/autoware_cmake/issues/40>`_)
  * feat(autoware_cmake): support USE_SCOPED_HEADER_INSTALL_DIR in autoware_ament_auto_package
  * Removed the FILES_MATCHING patterns from both install calls
  Removed unnecessary FILES_MATCHING patterns from install commands.
  ---------
  Co-authored-by: github-actions <github-actions@github.com>
* Contributors: Vishal Chauhan

1.1.0 (2025-11-10)
------------------
* feat: add autoware_ament_auto_package() macro (`#37 <https://github.com/autowarefoundation/autoware_cmake/issues/37>`_)
* feat: jazzy-porting, add jazzy distro condition for jazzy related compiling (`#35 <https://github.com/autowarefoundation/autoware_cmake/issues/35>`_)
  cmake env::jazzy-porting::add jazzy distro condition for jazzy related compiling
* fix: when using CMake >= 3.24 use CMAKE_COMPILE_WARNING_AS_ERROR variable instead of setting -Werror directly (`#33 <https://github.com/autowarefoundation/autoware_cmake/issues/33>`_)
* Contributors: Silvio Traversaro, Yutaka Kondo, 心刚

1.0.2 (2025-04-08)
------------------
* fix(autoware_package.cmake): workaround to avoid `missing tinyxml2::tinyxml2` (`#24 <https://github.com/autowarefoundation/autoware_cmake/issues/24>`_)
  * add tinyxml2 workaround
  * move
  ---------
* Contributors: Yutaka Kondo

1.0.1 (2025-03-17)
------------------
* fix(autoware_cmake): fix links to issues in CHANGELOG.rst files (`#13 <https://github.com/autowarefoundation/autoware_cmake/issues/13>`_)
* Contributors: Esteve Fernandez

1.0.0 (2024-05-02)
------------------
* Merge pull request `#1 <https://github.com/autowarefoundation/autoware_cmake/issues/1>`_ from youtalk/import-from-autoware-common
  feat: import from autoware_common
* add maintainer
* move to autoware_cmake
* Contributors: Yutaka Kondo
