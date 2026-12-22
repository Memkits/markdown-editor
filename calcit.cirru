
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |respo-markdown.calcit/ |reel.calcit/ |respo-feather.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'HighlightHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HighlightHost
            .highlight $ Fn app.comp.container/HighlightHost String app.comp.container/HighlightOptionsHost $ -> app.comp.container/HighlightResultHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :highlight |highlight
          :schema $ quote Trait
        'HighlightOptionsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HighlightOptionsHost (:language 'String)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'HighlightResultHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HighlightResultHost (:value 'String)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :value |value
          :schema $ quote Trait
        'collect-readable-text $ %{} 'CodeEntry
          :code $ quote $ defn collect-readable-text (children idx acc)
            if
              >= idx $ children :length
              , acc $ match (child-element-at children idx)
                (:some child)
                  recur children (inc idx)
                    if
                      not= (child :local-name) |pre
                      match
                        js-nullish->option $ child :text-content
                        (:some text) (conj acc text)
                        (:none) acc
                      , acc
                (:none)
                  recur children (inc idx) acc
          :schema $ quote $ Fn js-ffi.browser/DomChildrenHost Number (List String)
            -> $ List String
            :features :js-ffi
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ :states store
                preview? $ :preview? store
              div
                {} $ :class-name style-container
                div
                  {} (:id |article)
                    :style $ .merge ui/flex $ {}
                      :padding $ if preview? "|40px 240px 240px 240px" "|16px 16px 240px 16px"
                      :flex-shrink 0
                      :overflow :auto
                  comp-md-block (:content store)
                    {} (:css |)
                      :style $ {} $ :font-size 16
                      :highlight $ fn (code lang)
                        fn-type $ Fn String String $ -> String
                        highlight-code code lang
                if (not preview?)
                  Some $ textarea $ {} (:class-name css-textbox)
                    :value $ :content store
                    :placeholder "|Markdown syntax supported~"
                    :on-input $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn Op $ -> Unit
                        -> Unit
                      d! $ Op :content $ decode-map-as (:value e) 'String
                    :autofocus true
                  , None
                div ({})
                  div
                    {} $ :style $ {} (:position :fixed) (:top 0) (:right 0)
                    div
                      {} (:class-name css-icon)
                        :on-click $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn Op $ -> Unit
                            -> Unit
                          d! $ Op :toggle
                      comp-i :film 14 $ hsl 200 80 80
                    div
                      {} (:class-name css-icon)
                        :on-click $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn Op $ -> Unit
                            -> Unit
                          read-from-dom!
                      comp-i :volume-2 14 $ hsl 200 80 80
                  div
                    {} $ :style $ .merge ui/center
                      {} (:width 40) (:height 40) (:position :fixed) (:right 0) (:bottom 0)
                    a
                      {} (:href |https://github.com/Memkits/markdown-editor) (:target |_blank)
                      comp-i :github 14 $ hsl 200 80 80
                comp-typed-reel (>> states :reel) reel ({}) on-control
          :schema $ quote $ Fn (reel.typed/State Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'css-icon $ %{} 'CodeEntry
          :code $ quote $ defstyle css-icon
            {} $ |$0 $ merge ui/center
              {} (:width |40px) (:height |40px) (:cursor |pointer)
          :schema $ quote String
        'css-textbox $ %{} 'CodeEntry
          :code $ quote $ defstyle css-textbox
            {} $ |$0 $ merge ui/textarea ui/flex
              {} (:resize |none) (:flex-shrink |0) (:font-family ui/font-code) (:padding-bottom |240px) (:padding |16px) (:border-width "|0 0 0 1px")
                :border-color $ hsl 0 0 95
                :border-style |solid
                :background-color $ hsl 0 0 98
          :schema $ quote String
        'highlight-code $ %{} 'CodeEntry
          :code $ quote $ defn highlight-code (code lang)
            if (contains? supported-langs lang)
              let
                  host $ js-cast hljs 'app.comp.container/HighlightHost
                  options $ js-cast
                    js-object $ :language $ .unwrap (get supported-langs lang)
                    quote app.comp.container/HighlightOptionsHost
                  result $ .highlight host code options
                result :value
              let
                  escape-fn $ js-cast escape-html $ Fn String (-> String) (:features :js-ffi)
                escape-fn code
          :schema $ quote $ Fn String String (-> String) (:features :js-ffi)
        'read-from-dom! $ %{} 'CodeEntry
          :code $ quote $ defn read-from-dom! ()
            let
                article $ .unwrap $ query-selector "|#article > *"
                children $ article :children
                text $ join-string
                  collect-readable-text children 0 $ []
                  , &newline
              if-let
                key $ get-env |azure-key
                let
                    speech-queue! $ js-cast speechQueue $ Fn String String String
                      Fn $ -> Unit
                      -> Unit
                      :features :io :js-ffi
                  speech-queue! text key |en-US $ fn () &unit
                speak-text! text
              , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
        'speak-text! $ %{} 'CodeEntry
          :code $ quote $ defn speak-text! (text) (speech-synthesis-speak! text)
          :schema $ quote $ Fn String (-> Unit) (:features :js-ffi)
        'style-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-container
            {} $ |$0 $ .merge ui/global ui/row ui/fullscreen
              {} $ :overflow |hidden
          :schema $ quote String
        'supported-langs $ %{} 'CodeEntry
          :code $ quote $ def supported-langs
            {} (|clojure |clojure) (|clj |clojure) (|bash |bash) (|js |javascript) (|javascript |javascript) (|html |xml) (|xml |xml) (|css |css) (|coffeescript |coffeescript) (|coffee |coffeescript) (|ts |typescript) (|typescript |typescript)
          :schema $ quote $ Map String String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp >> <> div textarea a
          reel.comp.reel :refer $ comp-typed-reel
          respo-md.comp.md :refer $ comp-md-block
          |highlight.js/lib/core :default hljs
          |escape-html :default escape-html
          feather.core :refer $ comp-i
          respo.css :refer $ defstyle
          |@memkits/azure-speech-util :refer $ speechQueue
          js-ffi.browser :refer $ query-selector child-element-at speech-synthesis-speak!
          app.schema :refer $ Op
          js-ffi.contract :as contract
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            let
                mode $ .unwrap-or (get-env |mode) |release
              = mode |dev
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/markdown-editor/) (:title "|Markdown Editor") (:icon |http://cdn.tiye.me/logo/markdown-editor.png) (:storage-key |markdown-editor)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*mounted? $ %{} 'CodeEntry
          :code $ quote $ def *mounted? (ref false)
          :schema $ quote $ Ref Bool
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        'HighlightHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HighlightHost
            .register-language! $ Fn app.main/HighlightHost String JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :register-language! |registerLanguage
          :schema $ quote Trait
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (app.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (now-ms)
            when @*mounted? $ render-app!
            , &unit
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'dispatch-event! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-event! (op) (dispatch! op)
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            if config/dev? $ calcit.js/load-console-formatter!
            register-language! |clojure clojure-lang
            register-language! |bash bash-lang
            register-language! |coffeescript coffeescript-lang
            register-language! |javascript javascript-lang
            register-language! |css css-lang
            register-language! |xml xml-lang
            register-language! |typescript typescript-lang
            match
              storage-get $ .unwrap $ get config/site :storage-key
              (:some raw)
                match (schema/decode-store-text raw)
                  (:some stored)
                    dispatch! $ schema/Op :hydrate-storage stored
                  (:none)
                    raise "|Invalid stored Markdown editor state; existing archive is kept"
              (:none) &unit
            reset! *mounted? true
            render-app!
            listen-devtools! |a on-control!
            add-event-listener! |beforeunload $ fn (_) (persist-storage!)
            add-event-listener! |keydown $ fn (e) (on-window-keydown e)
            set-interval! persist-storage! 60000
            println "|App started."
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            narrow-element $ .unwrap $ query-selector |.app
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control) (dispatch! control)
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'on-window-keydown $ %{} 'CodeEntry
          :code $ quote $ defn on-window-keydown (event)
            let
                keyboard $ keyboard-event-host event
              when
                and
                  = |e $ keyboard :key
                  keyboard :meta-key?
                dispatch! $ schema/Op :toggle
            , &unit
          :schema $ quote $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            let
                store $ :store @*reel
              storage-set!
                .unwrap $ get config/site :storage-key
                format-cirru-edn $ schema/PersistedStore :content (:content store) :preview? $ :preview? store
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'register-language! $ %{} 'CodeEntry
          :code $ quote $ defn register-language! (name language)
            let
                host $ js-cast hljs 'app.main/HighlightHost
              .register-language! host name language
          :schema $ quote $ Fn String JsObject (-> Unit) (:features :js-ffi)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                let
                    show-hud! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  show-hud! |ok~ |Ok
                , &unit
              do
                let
                    show-hud-err! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                  show-hud-err! |error build-errors
                , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*reel on-control!
              , dispatch-event!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache!
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          app.schema :as schema
          reel.util :refer $ listen-devtools!
          app.config :as config
          |highlight.js/lib/core :default hljs
          |highlight.js/lib/languages/clojure :default clojure-lang
          |highlight.js/lib/languages/coffeescript :default coffeescript-lang
          |highlight.js/lib/languages/javascript :default javascript-lang
          |highlight.js/lib/languages/css :default css-lang
          |highlight.js/lib/languages/xml :default xml-lang
          |highlight.js/lib/languages/typescript :default typescript-lang
          |highlight.js/lib/languages/bash :default bash-lang
          |./calcit.build-errors.mjs :default build-errors
          |bottom-tip :default hud!
          js-ffi.browser :refer $ query-selector add-event-listener! set-interval! storage-get storage-set! keyboard-event-host
          reel.typed :as typed
          respo.ffi.browser :refer $ narrow-element
          js-ffi.shared :refer $ now-ms
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) String
            :content String
            :hydrate-storage app.schema/Store
            :toggle
          :schema $ quote EnumDef
        'PersistedStore $ %{} 'CodeEntry
          :code $ quote $ defstruct PersistedStore (:content String) (:preview? Bool)
          :schema $ quote StructDef
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp app.schema/Op reel.typed/Control
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store (:states respo.schema/States) (:content String) (:preview? Bool)
          :schema $ quote StructDef
        'decode-store $ %{} 'CodeEntry
          :code $ quote $ defn decode-store (data)
            match (try-struct->map data)
              (:some fields)
                struct-match data
                  Store nominal $ Some nominal
                  _ original $ match
                    try-decode-map-as (dissoc fields :states) PersistedStore
                    (:ok persisted)
                      Some $ Store :states ({}) :content persisted.:content :preview? persisted.:preview?
                    (:err _) None
              (:none)
                match
                  try-decode-map-as data $ Map Tag Dynamic
                  (:ok m)
                    match
                      try-decode-map-as (dissoc m :states) PersistedStore
                      (:ok persisted)
                        Some $ Store :states ({}) :content persisted.:content :preview? persisted.:preview?
                      (:err _) None
                  (:err _) None
          :schema $ quote $ Fn Input
            -> $ Option Store
            :generics Input
            :open :decode
        'decode-store-text $ %{} 'CodeEntry
          :code $ quote $ defn decode-store-text (raw)
            let
                normalized $ .replace (.replace raw "|%{} (quote Store)" "|%{} (quote PersistedStore)") "|%{} 'Store" "|%{} 'PersistedStore"
              match (try-parse-cirru-edn-as normalized app.schema/PersistedStore)
                (:ok persisted)
                  Some $ Store :states ({}) :content persisted.:content :preview? persisted.:preview?
                (:err _) None
          :schema $ quote $ Fn String
            -> $ Option Store
            :open :decode
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states ({}) :content | :preview? false
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ match
                  update-state-tree (:states store) cursor s
                  (Map next-states) next-states
                  _ $ :states store
              (:content c) (assoc store :content c)
              (:hydrate-storage d) d
              (:toggle) (update store :preview? not)
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          respo.cursor :refer $ update-state-tree
