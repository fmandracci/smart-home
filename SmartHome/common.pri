# qmake project file common to all models
#

!isEmpty(MECT_QTCREATOR_TEMPLATES) {
	# pre-elaboration
	check_missing_file.commands        = @perl $${MECT_QTCREATOR_TEMPLATES}/wizards/projects/MectSuite/MECT-template-project/cleanmissingpage.pl "$$_PRO_FILE_" "$$_PRO_FILE_PWD_"
	check_undeclared_variable.commands = @perl $${MECT_QTCREATOR_TEMPLATES}/wizards/projects/MectSuite/MECT-template-project/check_cross_var.pl "$$_PRO_FILE_PWD_"

        QMAKE_EXTRA_TARGETS += check_missing_file check_undeclared_variable
        PRE_TARGETDEPS      += check_missing_file check_undeclared_variable
}

# contains(QMAKE_HOST.os,"Windows") {
#         message(host operating system is Windows $$escape_expand(\n))
# } else : contains(QMAKE_HOST.os,"Linux") {
#         message(host operating system is GNU/Linux $$escape_expand(\n))
# }  else {
#         error(unknown host operating system $${QMAKE_HOST.os});
# }

# language: lupdate updates the .ts files, then lrelease builds the .qm files in the sources
qtPrepareTool(QT_LUPDATE, lupdate)
qtPrepareTool(QT_LRELEASE, lrelease)

lupdate.commands = $$QT_LUPDATE $$shell_quote($$_PRO_FILE_)
QMAKE_EXTRA_TARGETS += lupdate

lrelease_compiler.name     = lrelease ${QMAKE_FILE_IN}
lrelease_compiler.input    = TRANSLATIONS
lrelease_compiler.output   = ${QMAKE_FILE_PATH}/${QMAKE_FILE_BASE}.qm
lrelease_compiler.commands = $$QT_LRELEASE ${QMAKE_FILE_IN} -qm ${QMAKE_FILE_OUT}
lrelease_compiler.depends  = lupdate
lrelease_compiler.CONFIG  += no_link target_predeps
QMAKE_EXTRA_COMPILERS += lrelease_compiler

RESOURCES += languages.qrc

#Current Mect Suite Version:
DEFINES += "MECT_SUITE_VERSION=\\\"6.2.0\\\""
