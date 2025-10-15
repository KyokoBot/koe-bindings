if(TESTING)
  add_library(catch2 STATIC
    ${CMAKE_CURRENT_LIST_DIR}/catch2/catch_amalgamated.cpp
  )
  target_include_directories(catch2 PUBLIC ${CMAKE_CURRENT_LIST_DIR}/catch2)
  set_target_properties(catch2 PROPERTIES COMPILE_FLAGS 
    "${KOE_LIB_COMPILE_FLAGS}"
  )
endif()