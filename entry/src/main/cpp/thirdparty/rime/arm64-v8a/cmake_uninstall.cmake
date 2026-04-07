if (NOT EXISTS "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/install_manifest.txt")
    message(FATAL_ERROR "Cannot find install manifest: \"/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/install_manifest.txt\"")
endif(NOT EXISTS "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/install_manifest.txt")

file(READ "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/install_manifest.txt" files)
string(REGEX REPLACE "\n" ";" files "${files}")
foreach (file ${files})
    message(STATUS "Uninstalling \"$ENV{DESTDIR}${file}\"")
    if (EXISTS "$ENV{DESTDIR}${file}" OR IS_SYMLINK "$ENV{DESTDIR}${file}")
        execute_process(
            COMMAND /home/feiyu/linux/native/build-tools/cmake/bin/cmake -E remove "$ENV{DESTDIR}${file}"
            OUTPUT_VARIABLE rm_out
            RESULT_VARIABLE rm_retval
        )
        if(NOT ${rm_retval} EQUAL 0)
            message(FATAL_ERROR "Problem when removing \"$ENV{DESTDIR}${file}\"")
        endif (NOT ${rm_retval} EQUAL 0)
    else (EXISTS "$ENV{DESTDIR}${file}" OR IS_SYMLINK "$ENV{DESTDIR}${file}")
        message(STATUS "File \"$ENV{DESTDIR}${file}\" does not exist.")
    endif (EXISTS "$ENV{DESTDIR}${file}" OR IS_SYMLINK "$ENV{DESTDIR}${file}")
endforeach(file)
