FROM scratch

ADD 33e046a249d915386ee2b83eaf399bb2cf82bfd12fa62843b11c7a73e5a253aa.tar.xz /
ADD 724916ecbb983aaebbf0981c65c9d149edb1862f0c670a89f47052bf4dedd28c.tar.xz /
ADD 8fcfb8677d529a587382544a356df61c633d61ad5a7905f9f3d6cb3d6e6f2607.tar.xz /
ADD d9d9a8f3b6ddde53b2edf4ac6c52311463d01eb34a1e5f5ce3843e8c9329c31e.tar.xz /
ADD def23dd9d22f4a5808ea6b116e1b411c6a13027ecd542d0a5e05d7376701f486.tar.xz /
ADD f8d0beaeeb623acc85c55242f9680d8e1dbefa6fd68b6da121b49e0d513f1e16.tar.xz /

ENV LANG=en_US.UTF-8
ENV TZ=:/etc/localtime
ENV PATH=/var/lang/bin:/usr/local/bin:/usr/bin/:/bin:/opt/bin
ENV LD_LIBRARY_PATH=/var/lang/lib:/lib64:/usr/lib64:/var/runtime:/var/runtime/lib:/var/task:/var/task/lib:/opt/lib
ENV LAMBDA_TASK_ROOT=/var/task
ENV LAMBDA_RUNTIME_DIR=/var/runtime

WORKDIR /var/task

ENTRYPOINT ["/lambda-entrypoint.sh"]
