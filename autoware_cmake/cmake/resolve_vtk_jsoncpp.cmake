# Copyright 2026 The Autoware Contributors
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# cSpell:ignore jsoncpp
# PCL loads a subset of VTK. OpenCV's viz module also needs VTK's JsonCpp dependency.
if(TARGET opencv_viz AND TARGET VTK::jsoncpp AND NOT TARGET JsonCpp::JsonCpp)
  find_package(jsoncpp QUIET CONFIG)
endif()
