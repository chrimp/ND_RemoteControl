if(CONFIGURATION STREQUAL "Debug")
    return()
endif()

if(NOT EXISTS "${AOT_LIBRARY}")
    message(FATAL_ERROR "Flutter AOT library was not generated: ${AOT_LIBRARY}")
endif()

file(COPY_FILE "${AOT_LIBRARY}" "${DESTINATION}" ONLY_IF_DIFFERENT)
