module gen;
import bindgen, std::io;

fn void main()
{
  @generate(&cimgui, "cimgui", "cimgui.h", {});
}

fn void cimgui(String src, String out)
{
  BGTransCallbacks transfns = {
    .func = &bgstr::pascal_to_snake,
    .variable = &bgstr::pascal_to_snake,
    .constant = &bgstr::pascal_to_screaming,
    .type = &bgstr::snake_to_pascal,
  };

  BGOptions opts = {
    .out_name = out,
    .clang_args = { 
      "-I./headers",
      "-DCIMGUI_DEFINE_ENUMS_AND_STRUCTS",
    },
    .module_name = "cimgui",
    .no_verbose = true,
    .skip_errors = false,
  };

  bg::translate_header(src, opts, transfns)!!;
}

