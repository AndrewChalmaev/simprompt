function word --wraps='libreoffice --writer' --description 'libreoffice --writer'
  set -gx QT_QPA_PLATFORM "xcb"
  kstart -- libreoffice --writer --nologo
end
