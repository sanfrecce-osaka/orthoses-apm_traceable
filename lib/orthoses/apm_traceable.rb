# frozen_string_literal: true

require 'orthoses'
require_relative 'apm_traceable/version'

module Orthoses
  class ApmTraceable
    def initialize(loader)
      @loader = loader
    end

    def call
      include = CallTracer::Lazy.new
      store = include.trace('ApmTraceable::Tracer::ClassMethods#trace_methods') do
        @loader.call
      end

      include.captures.each do |capture|
        base_name = Utils.module_name(capture.method.receiver) or next
        store[base_name] << 'extend ApmTraceable::Tracer::ClassMethods'
      end
      store
    end
  end
end
