FROM scratch
ADD x86_64/19f0b6c170b43d3785760149522c6252191a3ee07ed60dbbea4daf817da540aa.tar.xz /
ADD x86_64/1a666700e6a4310a04cdab6a697a523100b527ac4e6d27d0b98f1a9049f7c0aa.tar.xz /
ADD x86_64/6d8eb75c29f323e3a36690d6e34d43544385152b96b288c257331df977992532.tar.xz /
ADD x86_64/7cf374f21309b9878305b9e0da7115ed1535065150ba4c48792f1a5d5a484cb4.tar.xz /
ADD x86_64/a60be71cec3a0eee7a9f82fe09d40ea8990591e3eecf1090e932e5fdafc4de28.tar.xz /
ADD x86_64/c1fc92f8fbb9fd0cc62b21a34f4387e0db63965e15912991fb410c13b0841723.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
