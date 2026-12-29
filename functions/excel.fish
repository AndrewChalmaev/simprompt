function excel --wraps='libreoffice --calc' --description 'libreoffice --calc'
  set -gx QT_QPA_PLATFORM "xcb"
  kstart -- libreoffice --calc --nologo
end
